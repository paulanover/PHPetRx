import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  CreateDateColumn,
  UpdateDateColumn,
  OneToMany,
  Index,
} from 'typeorm';
import { Exclude } from 'class-transformer';
import { Pet } from '../../pets/entities/pet.entity';
import { Appointment } from '../../appointments/entities/appointment.entity';
import { Payment } from '../../payments/entities/payment.entity';
import { MfaCode } from '../../auth/entities/mfa-code.entity';

export enum UserRole {
  PET_OWNER = 'pet_owner',
  VETERINARIAN = 'veterinarian',
  ADMIN = 'admin',
}

export enum UserStatus {
  PENDING_VERIFICATION = 'pending_verification',
  ACTIVE = 'active',
  SUSPENDED = 'suspended',
  DEACTIVATED = 'deactivated',
}

@Entity('users')
@Index(['email'], { unique: true })
export class User {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'varchar', length: 255, unique: true })
  email: string;

  @Column({ type: 'varchar', length: 255 })
  @Exclude()
  password: string;

  @Column({ type: 'varchar', length: 100 })
  firstName: string;

  @Column({ type: 'varchar', length: 100 })
  lastName: string;

  @Column({ type: 'varchar', length: 20, nullable: true })
  phoneNumber: string;

  @Column({ type: 'date', nullable: true })
  dateOfBirth: Date;

  @Column({ type: 'varchar', default: UserRole.PET_OWNER })
  role: UserRole;

  @Column({ type: 'varchar', default: UserStatus.PENDING_VERIFICATION })
  status: UserStatus;

  @Column({ type: 'boolean', default: false })
  isEmailVerified: boolean;

  @Column({ type: 'boolean', default: false })
  isPhoneVerified: boolean;

  @Column({ type: 'boolean', default: true })
  isMfaEnabled: boolean;

  @Column({ type: 'varchar', length: 500, nullable: true })
  profilePictureUrl: string;

  @Column({ type: 'text', nullable: true })
  bio: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  address: string;

  @Column({ type: 'varchar', length: 100, nullable: true })
  city: string;

  @Column({ type: 'varchar', length: 100, nullable: true })
  state: string;

  @Column({ type: 'varchar', length: 20, nullable: true })
  zipCode: string;

  @Column({ type: 'varchar', length: 100, nullable: true })
  country: string;

  // Notification preferences
  @Column({ type: 'boolean', default: true })
  emailNotifications: boolean;

  @Column({ type: 'boolean', default: true })
  pushNotifications: boolean;

  @Column({ type: 'boolean', default: false })
  smsNotifications: boolean;

  // Security fields
  @Column({ type: 'datetime', nullable: true })
  lastLoginAt: Date;

  @Column({ type: 'varchar', length: 45, nullable: true })
  lastLoginIp: string;

  @Column({ type: 'int', default: 0 })
  failedLoginAttempts: number;

  @Column({ type: 'datetime', nullable: true })
  lockedUntil: Date;

  @Column({ type: 'varchar', length: 255, nullable: true })
  @Exclude()
  refreshToken: string;

  @Column({ type: 'datetime', nullable: true })
  refreshTokenExpiresAt: Date;

  // Timestamps
  @CreateDateColumn()
  createdAt: Date;

  @UpdateDateColumn()
  updatedAt: Date;

  // Relations
  @OneToMany(() => Pet, (pet) => pet.owner)
  pets: Pet[];

  @OneToMany(() => Appointment, (appointment) => appointment.petOwner)
  appointments: Appointment[];

  @OneToMany(() => Payment, (payment) => payment.user)
  payments: Payment[];

  @OneToMany(() => MfaCode, (mfaCode) => mfaCode.user)
  mfaCodes: MfaCode[];

  // Helper methods
  get fullName(): string {
    return `${this.firstName} ${this.lastName}`;
  }

  isAccountLocked(): boolean {
    return this.lockedUntil && this.lockedUntil > new Date();
  }

  canLogin(): boolean {
    return (
      this.status === UserStatus.ACTIVE &&
      this.isEmailVerified &&
      !this.isAccountLocked()
    );
  }

  // Method to increment failed login attempts
  incrementFailedLoginAttempts(): void {
    this.failedLoginAttempts += 1;
    
    // Lock account after 5 failed attempts for 30 minutes
    if (this.failedLoginAttempts >= 5) {
      this.lockedUntil = new Date();
      this.lockedUntil.setMinutes(this.lockedUntil.getMinutes() + 30);
    }
  }

  // Method to reset failed login attempts
  resetFailedLoginAttempts(): void {
    this.failedLoginAttempts = 0;
    this.lockedUntil = null;
  }

  // Method to update last login
  updateLastLogin(ipAddress: string): void {
    this.lastLoginAt = new Date();
    this.lastLoginIp = ipAddress;
    this.resetFailedLoginAttempts();
  }
}
