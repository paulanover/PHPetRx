import {
  Injectable,
  BadRequestException,
  UnauthorizedException,
  ConflictException,
  NotFoundException,
  Logger,
} from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { JwtService } from '@nestjs/jwt';
import { ConfigService } from '@nestjs/config';
import * as bcrypt from 'bcryptjs';

import { User, UserStatus, UserRole } from '../../users/entities/user.entity';
import { MfaService } from './mfa.service';
import { EmailService } from './email.service';
import { RegisterDto } from '../dto/register.dto';
import { VerifyMfaDto } from '../dto/login.dto';
import { ResetPasswordDto } from '../dto/login.dto';

@Injectable()
export class AuthService {
  private readonly logger = new Logger(AuthService.name);

  constructor(
    @InjectRepository(User)
    private userRepository: Repository<User>,
    private jwtService: JwtService,
    private mfaService: MfaService,
    private emailService: EmailService,
    private configService: ConfigService,
  ) {}

  /**
   * Register a new user
   */
  async register(
    registerDto: RegisterDto,
    ipAddress: string,
    userAgent: string,
  ): Promise<{ user: User }> {
    // Check if user already exists
    const existingUser = await this.userRepository.findOne({
      where: { email: registerDto.email },
    });

    if (existingUser) {
      throw new ConflictException('An account with this email already exists');
    }

    // Hash password
    const saltRounds = parseInt(this.configService.get('BCRYPT_SALT_ROUNDS', '12'));
    const hashedPassword = await bcrypt.hash(registerDto.password, saltRounds);

    // Create user
    const user = this.userRepository.create({
      ...registerDto,
      password: hashedPassword,
      status: UserStatus.PENDING_VERIFICATION,
      isEmailVerified: false,
      dateOfBirth: registerDto.dateOfBirth ? new Date(registerDto.dateOfBirth) : null,
    });

    const savedUser = await this.userRepository.save(user);

    // Send MFA code for email verification
    await this.mfaService.generateAndSendCode(
      savedUser.email,
      'registration',
      savedUser.id,
      ipAddress,
      userAgent,
    );

    this.logger.log(`New user registered: ${savedUser.email}`);

    return { user: savedUser };
  }

  /**
   * Verify registration with MFA code
   */
  async verifyRegistration(verifyMfaDto: VerifyMfaDto): Promise<{ user: User }> {
    // Verify MFA code
    const mfaResult = await this.mfaService.verifyCode(
      verifyMfaDto.email,
      verifyMfaDto.code,
      'registration',
    );

    if (!mfaResult.success) {
      throw new BadRequestException('Invalid or expired verification code');
    }

    // Find and update user
    const user = await this.userRepository.findOne({
      where: { email: verifyMfaDto.email },
    });

    if (!user) {
      throw new NotFoundException('User not found');
    }

    user.isEmailVerified = true;
    user.status = UserStatus.ACTIVE;
    const updatedUser = await this.userRepository.save(user);

    // Send welcome email
    await this.emailService.sendWelcomeEmail(user.email, user.firstName);

    this.logger.log(`User email verified: ${user.email}`);

    return { user: updatedUser };
  }

  /**
   * Validate user credentials (used by LocalStrategy)
   */
  async validateUser(email: string, password: string): Promise<User | null> {
    const user = await this.userRepository.findOne({
      where: { email },
    });

    if (!user) {
      return null;
    }

    // Check if account is locked
    if (user.isAccountLocked()) {
      throw new UnauthorizedException('Account is temporarily locked. Please try again later.');
    }

    // Verify password
    const isPasswordValid = await bcrypt.compare(password, user.password);

    if (!isPasswordValid) {
      // Increment failed login attempts
      user.incrementFailedLoginAttempts();
      await this.userRepository.save(user);
      return null;
    }

    // Check if user can login
    if (!user.canLogin()) {
      let message = 'Account access denied.';
      if (user.status === UserStatus.PENDING_VERIFICATION) {
        message = 'Please verify your email address before logging in.';
      } else if (user.status === UserStatus.SUSPENDED) {
        message = 'Your account has been suspended. Please contact support.';
      }
      throw new UnauthorizedException(message);
    }

    return user;
  }

  /**
   * Initiate login process (send MFA code)
   */
  async initiateLogin(
    user: User,
    ipAddress: string,
    userAgent: string,
  ): Promise<{ requiresMfa: boolean }> {
    // Send MFA code
    await this.mfaService.generateAndSendCode(
      user.email,
      'login',
      user.id,
      ipAddress,
      userAgent,
    );

    this.logger.log(`Login MFA code sent to: ${user.email}`);

    return { requiresMfa: true };
  }

  /**
   * Complete login with MFA verification
   */
  async completeLogin(verifyMfaDto: VerifyMfaDto): Promise<{
    accessToken: string;
    refreshToken: string;
    user: Partial<User>;
  }> {
    // Verify MFA code
    const mfaResult = await this.mfaService.verifyCode(
      verifyMfaDto.email,
      verifyMfaDto.code,
      'login',
    );

    if (!mfaResult.success) {
      throw new BadRequestException('Invalid or expired verification code');
    }

    // Find user
    const user = await this.userRepository.findOne({
      where: { email: verifyMfaDto.email },
    });

    if (!user) {
      throw new NotFoundException('User not found');
    }

    // Update last login
    user.updateLastLogin(''); // IP will be updated by controller
    await this.userRepository.save(user);

    // Generate tokens
    const tokens = await this.generateTokens(user);

    // Update refresh token in database
    user.refreshToken = tokens.refreshToken;
    user.refreshTokenExpiresAt = new Date();
    user.refreshTokenExpiresAt.setDate(
      user.refreshTokenExpiresAt.getDate() + 7, // 7 days
    );
    await this.userRepository.save(user);

    this.logger.log(`User logged in successfully: ${user.email}`);

    return {
      ...tokens,
      user: {
        id: user.id,
        email: user.email,
        firstName: user.firstName,
        lastName: user.lastName,
        role: user.role,
        status: user.status,
        isEmailVerified: user.isEmailVerified,
        profilePictureUrl: user.profilePictureUrl,
      },
    };
  }

  /**
   * Generate JWT tokens
   */
  private async generateTokens(user: User): Promise<{
    accessToken: string;
    refreshToken: string;
  }> {
    const payload = {
      sub: user.id,
      email: user.email,
      role: user.role,
    };

    const [accessToken, refreshToken] = await Promise.all([
      this.jwtService.signAsync(payload, {
        secret: this.configService.get('JWT_SECRET'),
        expiresIn: this.configService.get('JWT_EXPIRES_IN', '24h'),
      }),
      this.jwtService.signAsync(payload, {
        secret: this.configService.get('JWT_REFRESH_SECRET'),
        expiresIn: this.configService.get('JWT_REFRESH_EXPIRES_IN', '7d'),
      }),
    ]);

    return { accessToken, refreshToken };
  }

  /**
   * Refresh access token
   */
  async refreshToken(refreshToken: string): Promise<{
    accessToken: string;
    refreshToken: string;
  }> {
    try {
      const payload = await this.jwtService.verifyAsync(refreshToken, {
        secret: this.configService.get('JWT_REFRESH_SECRET'),
      });

      const user = await this.userRepository.findOne({
        where: { id: payload.sub },
      });

      if (!user || user.refreshToken !== refreshToken) {
        throw new UnauthorizedException('Invalid refresh token');
      }

      // Check if refresh token is expired
      if (user.refreshTokenExpiresAt && user.refreshTokenExpiresAt < new Date()) {
        throw new UnauthorizedException('Refresh token expired');
      }

      // Generate new tokens
      const tokens = await this.generateTokens(user);

      // Update refresh token in database
      user.refreshToken = tokens.refreshToken;
      user.refreshTokenExpiresAt = new Date();
      user.refreshTokenExpiresAt.setDate(
        user.refreshTokenExpiresAt.getDate() + 7,
      );
      await this.userRepository.save(user);

      return tokens;
    } catch (error) {
      throw new UnauthorizedException('Invalid refresh token');
    }
  }

  /**
   * Logout user
   */
  async logout(userId: string): Promise<void> {
    const user = await this.userRepository.findOne({
      where: { id: userId },
    });

    if (user) {
      user.refreshToken = null;
      user.refreshTokenExpiresAt = null;
      await this.userRepository.save(user);
    }

    this.logger.log(`User logged out: ${userId}`);
  }

  /**
   * Forgot password
   */
  async forgotPassword(
    email: string,
    ipAddress: string,
    userAgent: string,
  ): Promise<void> {
    const user = await this.userRepository.findOne({
      where: { email },
    });

    // Always return success to prevent email enumeration
    if (!user) {
      this.logger.warn(`Password reset requested for non-existent email: ${email}`);
      return;
    }

    // Send MFA code for password reset
    await this.mfaService.generateAndSendCode(
      email,
      'password_reset',
      user.id,
      ipAddress,
      userAgent,
    );

    this.logger.log(`Password reset code sent to: ${email}`);
  }

  /**
   * Reset password with MFA code
   */
  async resetPassword(resetPasswordDto: ResetPasswordDto): Promise<void> {
    // Verify MFA code
    const mfaResult = await this.mfaService.verifyCode(
      resetPasswordDto.email,
      resetPasswordDto.code,
      'password_reset',
    );

    if (!mfaResult.success) {
      throw new BadRequestException('Invalid or expired reset code');
    }

    // Find user
    const user = await this.userRepository.findOne({
      where: { email: resetPasswordDto.email },
    });

    if (!user) {
      throw new NotFoundException('User not found');
    }

    // Hash new password
    const saltRounds = parseInt(this.configService.get('BCRYPT_SALT_ROUNDS', '12'));
    const hashedPassword = await bcrypt.hash(resetPasswordDto.newPassword, saltRounds);

    // Update password and reset failed attempts
    user.password = hashedPassword;
    user.resetFailedLoginAttempts();
    user.refreshToken = null; // Invalidate all sessions
    user.refreshTokenExpiresAt = null;

    await this.userRepository.save(user);

    this.logger.log(`Password reset successfully for: ${user.email}`);
  }

  /**
   * Change password for authenticated user
   */
  async changePassword(
    userId: string,
    currentPassword: string,
    newPassword: string,
  ): Promise<void> {
    const user = await this.userRepository.findOne({
      where: { id: userId },
    });

    if (!user) {
      throw new NotFoundException('User not found');
    }

    // Verify current password
    const isCurrentPasswordValid = await bcrypt.compare(currentPassword, user.password);
    if (!isCurrentPasswordValid) {
      throw new BadRequestException('Current password is incorrect');
    }

    // Hash new password
    const saltRounds = parseInt(this.configService.get('BCRYPT_SALT_ROUNDS', '12'));
    const hashedPassword = await bcrypt.hash(newPassword, saltRounds);

    // Update password
    user.password = hashedPassword;
    user.refreshToken = null; // Invalidate all sessions
    user.refreshTokenExpiresAt = null;

    await this.userRepository.save(user);

    this.logger.log(`Password changed for user: ${userId}`);
  }

  /**
   * Verify email with MFA code
   */
  async verifyEmail(email: string, code: string): Promise<void> {
    const mfaResult = await this.mfaService.verifyCode(
      email,
      code,
      'email_verification',
    );

    if (!mfaResult.success) {
      throw new BadRequestException('Invalid or expired verification code');
    }

    const user = await this.userRepository.findOne({
      where: { email },
    });

    if (!user) {
      throw new NotFoundException('User not found');
    }

    user.isEmailVerified = true;
    await this.userRepository.save(user);

    this.logger.log(`Email verified for user: ${user.email}`);
  }

  /**
   * Get user profile
   */
  async getProfile(userId: string): Promise<Partial<User>> {
    const user = await this.userRepository.findOne({
      where: { id: userId },
      relations: ['pets'],
    });

    if (!user) {
      throw new NotFoundException('User not found');
    }

    // Remove sensitive information
    const { password, refreshToken, ...profile } = user;

    return profile;
  }

  /**
   * Find user by ID (for JWT strategy)
   */
  async findById(id: string): Promise<User | null> {
    return this.userRepository.findOne({
      where: { id },
    });
  }
}
