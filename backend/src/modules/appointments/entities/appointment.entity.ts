import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  CreateDateColumn,
  UpdateDateColumn,
  ManyToOne,
  OneToOne,
  OneToMany,
  JoinColumn,
  Index,
} from 'typeorm';
import { User } from '../../users/entities/user.entity';
import { Pet } from '../../pets/entities/pet.entity';
import { Veterinarian } from '../../vets/entities/veterinarian.entity';
import { Payment } from '../../payments/entities/payment.entity';
import { MedicalRecord } from '../../medical-records/entities/medical-record.entity';

export enum AppointmentStatus {
  PENDING = 'pending',           // Waiting for vet confirmation
  CONFIRMED = 'confirmed',       // Vet has confirmed
  CHECKED_IN = 'checked_in',     // Pet owner has checked in
  IN_PROGRESS = 'in_progress',   // Appointment is ongoing
  COMPLETED = 'completed',       // Appointment finished
  CANCELLED = 'cancelled',       // Cancelled by either party
  NO_SHOW = 'no_show',          // Pet owner didn't show up
  RESCHEDULED = 'rescheduled',   // Moved to different time
}

export enum AppointmentType {
  ROUTINE_CHECKUP = 'routine_checkup',
  VACCINATION = 'vaccination',
  EMERGENCY = 'emergency',
  SURGERY = 'surgery',
  DENTAL_CLEANING = 'dental_cleaning',
  GROOMING = 'grooming',
  CONSULTATION = 'consultation',
  FOLLOW_UP = 'follow_up',
  SPAY_NEUTER = 'spay_neuter',
  DIAGNOSTIC = 'diagnostic',
  OTHER = 'other',
}

export enum AppointmentPriority {
  LOW = 'low',
  NORMAL = 'normal',
  HIGH = 'high',
  URGENT = 'urgent',
  EMERGENCY = 'emergency',
}

@Entity('appointments')
@Index(['appointmentDate', 'appointmentTime'])
@Index(['status'])
@Index(['veterinarianId', 'appointmentDate'])
export class Appointment {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  // Basic appointment information
  @Column({ type: 'date' })
  appointmentDate: Date;

  @Column({ type: 'time' })
  appointmentTime: string;

  @Column({ type: 'int', default: 30 })
  duration: number; // in minutes

  @Column({ type: 'varchar', default: AppointmentStatus.PENDING })
  status: AppointmentStatus;

  @Column({ type: 'varchar', default: AppointmentType.ROUTINE_CHECKUP })
  type: AppointmentType;

  @Column({ type: 'varchar', default: AppointmentPriority.NORMAL })
  priority: AppointmentPriority;

  // Appointment details
  @Column({ type: 'text', nullable: true })
  reasonForVisit: string;

  @Column({ type: 'text', nullable: true })
  symptoms: string;

  @Column({ type: 'text', nullable: true })
  petOwnerNotes: string;

  @Column({ type: 'text', nullable: true })
  vetNotes: string;

  @Column({ type: 'text', nullable: true })
  specialInstructions: string;

  // Pricing
  @Column({ type: 'decimal', precision: 8, scale: 2, nullable: true })
  estimatedCost: number;

  @Column({ type: 'decimal', precision: 8, scale: 2, nullable: true })
  actualCost: number;

  @Column({ type: 'varchar', length: 10, default: 'USD' })
  currency: string;

  // Service details
  @Column({ type: 'json', nullable: true })
  services: {
    name: string;
    description: string;
    price: number;
    completed: boolean;
  }[];

  // Timing information
  @Column({ type: 'datetime', nullable: true })
  checkedInAt: Date;

  @Column({ type: 'datetime', nullable: true })
  startedAt: Date;

  @Column({ type: 'datetime', nullable: true })
  completedAt: Date;

  @Column({ type: 'datetime', nullable: true })
  cancelledAt: Date;

  @Column({ type: 'varchar', length: 255, nullable: true })
  cancellationReason: string;

  @Column({ type: 'varchar', length: 50, nullable: true })
  cancelledBy: string; // 'pet_owner', 'veterinarian', 'system'

  // Rescheduling information
  @Column({ type: 'uuid', nullable: true })
  originalAppointmentId: string;

  @Column({ type: 'uuid', nullable: true })
  rescheduledToAppointmentId: string;

  @Column({ type: 'datetime', nullable: true })
  rescheduledAt: Date;

  @Column({ type: 'varchar', length: 255, nullable: true })
  rescheduleReason: string;

  // Reminder and notification settings
  @Column({ type: 'boolean', default: true })
  sendReminders: boolean;

  @Column({ type: 'datetime', nullable: true })
  reminderSentAt: Date;

  @Column({ type: 'json', nullable: true })
  reminderHistory: {
    type: string; // 'email', 'sms', 'push'
    sentAt: Date;
    status: string; // 'sent', 'delivered', 'failed'
  }[];

  // Follow-up information
  @Column({ type: 'boolean', default: false })
  requiresFollowUp: boolean;

  @Column({ type: 'date', nullable: true })
  followUpDate: Date;

  @Column({ type: 'text', nullable: true })
  followUpNotes: string;

  // Emergency information
  @Column({ type: 'boolean', default: false })
  isEmergency: boolean;

  @Column({ type: 'varchar', length: 20, nullable: true })
  emergencyContactPhone: string;

  // Location information (for mobile vets)
  @Column({ type: 'varchar', length: 255, nullable: true })
  appointmentAddress: string;

  @Column({ type: 'decimal', precision: 10, scale: 8, nullable: true })
  appointmentLatitude: number;

  @Column({ type: 'decimal', precision: 11, scale: 8, nullable: true })
  appointmentLongitude: number;

  // Rating and feedback
  @Column({ type: 'int', nullable: true })
  petOwnerRating: number; // 1-5 stars

  @Column({ type: 'text', nullable: true })
  petOwnerFeedback: string;

  @Column({ type: 'int', nullable: true })
  vetRating: number; // 1-5 stars for pet owner

  @Column({ type: 'text', nullable: true })
  vetFeedback: string;

  // Timestamps
  @CreateDateColumn()
  createdAt: Date;

  @UpdateDateColumn()
  updatedAt: Date;

  // Foreign Keys
  @Column({ type: 'uuid' })
  petOwnerId: string;

  @Column({ type: 'uuid' })
  petId: string;

  @Column({ type: 'uuid' })
  veterinarianId: string;

  // Relations
  @ManyToOne(() => User, (user) => user.appointments, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'petOwnerId' })
  petOwner: User;

  @ManyToOne(() => Pet, (pet) => pet.appointments, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'petId' })
  pet: Pet;

  @ManyToOne(() => Veterinarian, (vet) => vet.appointments, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'veterinarianId' })
  veterinarian: Veterinarian;

  @OneToOne(() => Payment, (payment) => payment.appointment)
  payment: Payment;

  @OneToMany(() => MedicalRecord, (record) => record.appointment)
  medicalRecords: MedicalRecord[];

  // Helper Methods
  getAppointmentDateTime(): Date {
    const [hours, minutes] = this.appointmentTime.split(':').map(Number);
    const dateTime = new Date(this.appointmentDate);
    dateTime.setHours(hours, minutes, 0, 0);
    return dateTime;
  }

  getEndDateTime(): Date {
    const startTime = this.getAppointmentDateTime();
    const endTime = new Date(startTime);
    endTime.setMinutes(endTime.getMinutes() + this.duration);
    return endTime;
  }

  isUpcoming(): boolean {
    return this.getAppointmentDateTime() > new Date();
  }

  isPast(): boolean {
    return this.getAppointmentDateTime() < new Date();
  }

  isToday(): boolean {
    const today = new Date();
    const appointmentDate = new Date(this.appointmentDate);
    return (
      today.getFullYear() === appointmentDate.getFullYear() &&
      today.getMonth() === appointmentDate.getMonth() &&
      today.getDate() === appointmentDate.getDate()
    );
  }

  canBeCancelled(): boolean {
    const now = new Date();
    const appointmentTime = this.getAppointmentDateTime();
    const hoursUntilAppointment = (appointmentTime.getTime() - now.getTime()) / (1000 * 60 * 60);
    
    return (
      [AppointmentStatus.PENDING, AppointmentStatus.CONFIRMED].includes(this.status) &&
      hoursUntilAppointment >= 24 // Must be at least 24 hours before appointment
    );
  }

  canBeRescheduled(): boolean {
    return this.canBeCancelled(); // Same rules as cancellation
  }

  isActive(): boolean {
    return [
      AppointmentStatus.PENDING,
      AppointmentStatus.CONFIRMED,
      AppointmentStatus.CHECKED_IN,
      AppointmentStatus.IN_PROGRESS,
    ].includes(this.status);
  }

  isCompleted(): boolean {
    return this.status === AppointmentStatus.COMPLETED;
  }

  isCancelled(): boolean {
    return this.status === AppointmentStatus.CANCELLED;
  }

  getDurationInHours(): number {
    return this.duration / 60;
  }

  getTotalCost(): number {
    return this.actualCost || this.estimatedCost || 0;
  }

  getFormattedDate(): string {
    return new Date(this.appointmentDate).toLocaleDateString();
  }

  getFormattedTime(): string {
    const [hours, minutes] = this.appointmentTime.split(':').map(Number);
    const period = hours >= 12 ? 'PM' : 'AM';
    const displayHours = hours > 12 ? hours - 12 : hours === 0 ? 12 : hours;
    return `${displayHours}:${minutes.toString().padStart(2, '0')} ${period}`;
  }

  getStatusColor(): string {
    switch (this.status) {
      case AppointmentStatus.PENDING:
        return '#FFA500'; // Orange
      case AppointmentStatus.CONFIRMED:
        return '#4CAF50'; // Green
      case AppointmentStatus.IN_PROGRESS:
        return '#2196F3'; // Blue
      case AppointmentStatus.COMPLETED:
        return '#8BC34A'; // Light Green
      case AppointmentStatus.CANCELLED:
        return '#F44336'; // Red
      case AppointmentStatus.NO_SHOW:
        return '#9E9E9E'; // Gray
      default:
        return '#607D8B'; // Blue Gray
    }
  }

  getPriorityColor(): string {
    switch (this.priority) {
      case AppointmentPriority.LOW:
        return '#4CAF50'; // Green
      case AppointmentPriority.NORMAL:
        return '#2196F3'; // Blue
      case AppointmentPriority.HIGH:
        return '#FF9800'; // Orange
      case AppointmentPriority.URGENT:
        return '#F44336'; // Red
      case AppointmentPriority.EMERGENCY:
        return '#E91E63'; // Pink
      default:
        return '#607D8B'; // Blue Gray
    }
  }

  needsPayment(): boolean {
    return (
      this.status === AppointmentStatus.COMPLETED &&
      this.actualCost > 0 &&
      !this.payment
    );
  }

  canCheckIn(): boolean {
    const now = new Date();
    const appointmentTime = this.getAppointmentDateTime();
    const minutesUntilAppointment = (appointmentTime.getTime() - now.getTime()) / (1000 * 60);
    
    return (
      this.status === AppointmentStatus.CONFIRMED &&
      minutesUntilAppointment <= 30 && // Can check in up to 30 minutes early
      minutesUntilAppointment >= -15    // Can check in up to 15 minutes late
    );
  }
}
