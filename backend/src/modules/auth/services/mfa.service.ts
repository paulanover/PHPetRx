import { Injectable, BadRequestException } from '@nestjs/common';
import { ThrottlerException } from '@nestjs/throttler';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, LessThan } from 'typeorm';
import { ConfigService } from '@nestjs/config';
import { Cron, CronExpression } from '@nestjs/schedule';
import * as crypto from 'crypto';

import { MfaCode } from '../entities/mfa-code.entity';
import { EmailService } from './email.service';
import { RedisService } from './redis.service';

@Injectable()
export class MfaService {
  constructor(
    @InjectRepository(MfaCode)
    private mfaCodeRepository: Repository<MfaCode>,
    private emailService: EmailService,
    private redisService: RedisService,
    private configService: ConfigService,
  ) {}

  /**
   * Generate and send MFA code via email
   */
  async generateAndSendCode(
    email: string,
    purpose: string,
    userId?: string,
    ipAddress?: string,
    userAgent?: string,
  ): Promise<{ success: boolean; message: string }> {
    // Check rate limiting
    await this.checkRateLimit(email);

    // Generate 6-digit code
    const code = this.generateCode();
    
    // Calculate expiry time
    const expiryMinutes = parseInt(
      this.configService.get('MFA_CODE_EXPIRY_MINUTES', '10'),
    );
    const expiresAt = new Date();
    expiresAt.setMinutes(expiresAt.getMinutes() + expiryMinutes);

    // Invalidate any existing codes for this email and purpose
    await this.invalidateExistingCodes(email, purpose);

    // Save new MFA code
    const mfaCode = this.mfaCodeRepository.create({
      code,
      email,
      purpose,
      expiresAt,
      userId,
      ipAddress,
      userAgent,
    });

    await this.mfaCodeRepository.save(mfaCode);

    // Send email
    const emailSent = await this.emailService.sendMfaCode(email, code, purpose, expiryMinutes);

    if (!emailSent) {
      throw new BadRequestException('Failed to send verification code');
    }

    // Update rate limiting
    await this.updateRateLimit(email);

    return {
      success: true,
      message: `Verification code sent to ${this.maskEmail(email)}`,
    };
  }

  /**
   * Verify MFA code
   */
  async verifyCode(
    email: string,
    code: string,
    purpose: string,
  ): Promise<{ success: boolean; userId?: string; message: string }> {
    const mfaCode = await this.mfaCodeRepository.findOne({
      where: {
        email,
        code,
        purpose,
        isUsed: false,
      },
      relations: ['user'],
    });

    if (!mfaCode) {
      throw new BadRequestException('Invalid or expired verification code');
    }

    // Increment attempts
    mfaCode.attempts += 1;
    await this.mfaCodeRepository.save(mfaCode);

    // Check if code is still valid
    if (!mfaCode.isValid()) {
      if (mfaCode.isExpired()) {
        throw new BadRequestException('Verification code has expired');
      }
      if (mfaCode.attempts >= 3) {
        throw new BadRequestException('Too many failed attempts. Please request a new code');
      }
    }

    // Mark code as used
    mfaCode.isUsed = true;
    await this.mfaCodeRepository.save(mfaCode);

    return {
      success: true,
      userId: mfaCode.userId,
      message: 'Verification code confirmed successfully',
    };
  }

  /**
   * Generate 6-digit numeric code
   */
  private generateCode(): string {
    return crypto.randomInt(100000, 999999).toString();
  }

  /**
   * Check rate limiting for email
   */
  private async checkRateLimit(email: string): Promise<void> {
    const windowMinutes = parseInt(
      this.configService.get('MFA_RATE_LIMIT_WINDOW_MINUTES', '15'),
    );
    const maxRequests = parseInt(
      this.configService.get('MFA_RATE_LIMIT_MAX_REQUESTS', '3'),
    );

    const key = `mfa_rate_limit:${email}`;
    const currentCount = await this.redisService.get(key);

    if (currentCount && parseInt(currentCount) >= maxRequests) {
      throw new ThrottlerException(
        `Too many verification requests. Please wait ${windowMinutes} minutes before trying again.`,
      );
    }
  }

  /**
   * Update rate limiting counter
   */
  private async updateRateLimit(email: string): Promise<void> {
    const windowMinutes = parseInt(
      this.configService.get('MFA_RATE_LIMIT_WINDOW_MINUTES', '15'),
    );
    const key = `mfa_rate_limit:${email}`;
    const ttl = windowMinutes * 60; // Convert to seconds

    const currentCount = await this.redisService.get(key);
    const newCount = currentCount ? parseInt(currentCount) + 1 : 1;

    await this.redisService.setex(key, ttl, newCount.toString());
  }

  /**
   * Invalidate existing codes for email and purpose
   */
  private async invalidateExistingCodes(email: string, purpose: string): Promise<void> {
    await this.mfaCodeRepository.update(
      {
        email,
        purpose,
        isUsed: false,
      },
      {
        isUsed: true,
      },
    );
  }

  /**
   * Mask email for security (show first 2 chars and domain)
   */
  private maskEmail(email: string): string {
    const [username, domain] = email.split('@');
    if (username.length <= 2) {
      return `${username}***@${domain}`;
    }
    return `${username.substring(0, 2)}***@${domain}`;
  }

  /**
   * Clean up expired MFA codes (runs every hour)
   */
  @Cron(CronExpression.EVERY_HOUR)
  async cleanupExpiredCodes(): Promise<void> {
    const deleted = await this.mfaCodeRepository.delete({
      expiresAt: LessThan(new Date()),
    });

    if (deleted.affected > 0) {
      console.log(`Cleaned up ${deleted.affected} expired MFA codes`);
    }
  }

  /**
   * Get MFA statistics (for admin/monitoring)
   */
  async getMfaStats(): Promise<{
    totalCodes: number;
    activeCodes: number;
    expiredCodes: number;
    usedCodes: number;
  }> {
    const [totalCodes, activeCodes, expiredCodes, usedCodes] = await Promise.all([
      this.mfaCodeRepository.count(),
      this.mfaCodeRepository.count({
        where: {
          isUsed: false,
          expiresAt: LessThan(new Date()),
        },
      }),
      this.mfaCodeRepository.count({
        where: {
          expiresAt: LessThan(new Date()),
        },
      }),
      this.mfaCodeRepository.count({
        where: {
          isUsed: true,
        },
      }),
    ]);

    return {
      totalCodes,
      activeCodes,
      expiredCodes,
      usedCodes,
    };
  }
}
