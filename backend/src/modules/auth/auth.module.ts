import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { PassportModule } from '@nestjs/passport';
import { JwtModule } from '@nestjs/jwt';
import { ConfigModule, ConfigService } from '@nestjs/config';

// Entities
import { User } from '../users/entities/user.entity';
import { MfaCode } from './entities/mfa-code.entity';

// Services
import { AuthService } from './services/auth.service';
import { MfaService } from './services/mfa.service';
import { EmailService } from './services/email.service';
import { RedisService } from './services/redis.service';

// Controllers
import { AuthController } from './controllers/auth.controller';

// Strategies
import { JwtStrategy } from './strategies/jwt.strategy';
import { LocalStrategy } from './strategies/local.strategy';

// Guards
import { JwtAuthGuard } from './guards/jwt-auth.guard';
import { LocalAuthGuard } from './guards/local-auth.guard';
import { MfaGuard } from './guards/mfa.guard';

@Module({
  imports: [
    TypeOrmModule.forFeature([User, MfaCode]),
    PassportModule.register({ defaultStrategy: 'jwt' }),
    JwtModule.registerAsync({
      imports: [ConfigModule],
      useFactory: (configService: ConfigService) => ({
        secret: configService.get('JWT_SECRET'),
        signOptions: {
          expiresIn: configService.get('JWT_EXPIRES_IN', '24h'),
        },
      }),
      inject: [ConfigService],
    }),
  ],
  controllers: [AuthController],
  providers: [
    AuthService,
    MfaService,
    EmailService,
    RedisService,
    JwtStrategy,
    LocalStrategy,
    JwtAuthGuard,
    LocalAuthGuard,
    MfaGuard,
  ],
  exports: [
    AuthService,
    MfaService,
    JwtAuthGuard,
    MfaGuard,
    PassportModule,
  ],
})
export class AuthModule {}
