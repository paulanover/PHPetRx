import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  CreateDateColumn,
  UpdateDateColumn,
  OneToOne,
  OneToMany,
  JoinColumn,
  Index,
} from 'typeorm';
import { User } from '../../users/entities/user.entity';
import { Appointment } from '../../appointments/entities/appointment.entity';
import { MedicalRecord } from '../../medical-records/entities/medical-record.entity';

export enum VetSpecialty {
  GENERAL_PRACTICE = 'general_practice',
  EMERGENCY_CRITICAL_CARE = 'emergency_critical_care',
  SURGERY = 'surgery',
  INTERNAL_MEDICINE = 'internal_medicine',
  CARDIOLOGY = 'cardiology',
  DERMATOLOGY = 'dermatology',
  ONCOLOGY = 'oncology',
  OPHTHALMOLOGY = 'ophthalmology',
  ORTHOPEDICS = 'orthopedics',
  NEUROLOGY = 'neurology',
  DENTISTRY = 'dentistry',
  EXOTIC_ANIMALS = 'exotic_animals',
  BEHAVIOR = 'behavior',
  REPRODUCTION = 'reproduction',
  PATHOLOGY = 'pathology',
}

export enum VetStatus {
  PENDING_VERIFICATION = 'pending_verification',
  ACTIVE = 'active',
  SUSPENDED = 'suspended',
  INACTIVE = 'inactive',
}

export enum ClinicType {
  PRIVATE_PRACTICE = 'private_practice',
  ANIMAL_HOSPITAL = 'animal_hospital',
  EMERGENCY_CLINIC = 'emergency_clinic',
  MOBILE_VET = 'mobile_vet',
  SPECIALTY_CLINIC = 'specialty_clinic',
  UNIVERSITY_CLINIC = 'university_clinic',
}

@Entity('veterinarians')
@Index(['licenseNumber'], { unique: true })
export class Veterinarian {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  // Professional Information
  @Column({ type: 'varchar', length: 100, unique: true })
  licenseNumber: string;

  @Column({ type: 'varchar', length: 100 })
  licenseState: string;

  @Column({ type: 'date' })
  licenseExpiryDate: Date;

  @Column({ type: 'varchar', default: VetStatus.PENDING_VERIFICATION })
  status: VetStatus;

  @Column({ type: 'boolean', default: false })
  isVerified: boolean;

  @Column({ type: 'date', nullable: true })
  verifiedAt: Date;

  @Column({ type: 'varchar', length: 255, nullable: true })
  verifiedBy: string; // Admin who verified

  // Specialties (stored as JSON array)
  @Column({ type: 'json', nullable: true })
  specialties: VetSpecialty[];

  @Column({ type: 'int', default: 0 })
  yearsOfExperience: number;

  @Column({ type: 'varchar', length: 255, nullable: true })
  veterinarySchool: string;

  @Column({ type: 'int', nullable: true })
  graduationYear: number;

  @Column({ type: 'text', nullable: true })
  certifications: string;

  @Column({ type: 'text', nullable: true })
  awards: string;

  @Column({ type: 'text', nullable: true })
  professionalBio: string;

  // Clinic Information
  @Column({ type: 'varchar', length: 255 })
  clinicName: string;

  @Column({ type: 'varchar', default: ClinicType.PRIVATE_PRACTICE })
  clinicType: ClinicType;

  @Column({ type: 'varchar', length: 255 })
  clinicAddress: string;

  @Column({ type: 'varchar', length: 100 })
  clinicCity: string;

  @Column({ type: 'varchar', length: 100 })
  clinicState: string;

  @Column({ type: 'varchar', length: 20 })
  clinicZipCode: string;

  @Column({ type: 'varchar', length: 100, default: 'United States' })
  clinicCountry: string;

  @Column({ type: 'varchar', length: 20 })
  clinicPhone: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  clinicEmail: string;

  @Column({ type: 'varchar', length: 500, nullable: true })
  clinicWebsite: string;

  @Column({ type: 'decimal', precision: 10, scale: 8, nullable: true })
  latitude: number;

  @Column({ type: 'decimal', precision: 11, scale: 8, nullable: true })
  longitude: number;

  // Working Hours (stored as JSON)
  @Column({ type: 'json', nullable: true })
  workingHours: {
    monday: { open: string; close: string; isOpen: boolean };
    tuesday: { open: string; close: string; isOpen: boolean };
    wednesday: { open: string; close: string; isOpen: boolean };
    thursday: { open: string; close: string; isOpen: boolean };
    friday: { open: string; close: string; isOpen: boolean };
    saturday: { open: string; close: string; isOpen: boolean };
    sunday: { open: string; close: string; isOpen: boolean };
  };

  // Services and Pricing
  @Column({ type: 'json', nullable: true })
  services: {
    name: string;
    description: string;
    price: number;
    duration: number; // in minutes
    isActive: boolean;
  }[];

  @Column({ type: 'decimal', precision: 8, scale: 2, nullable: true })
  consultationFee: number;

  @Column({ type: 'decimal', precision: 8, scale: 2, nullable: true })
  emergencyFee: number;

  @Column({ type: 'boolean', default: true })
  acceptsEmergencies: boolean;

  @Column({ type: 'boolean', default: true })
  acceptsNewPatients: boolean;

  // Ratings and Reviews
  @Column({ type: 'decimal', precision: 3, scale: 2, default: 0 })
  averageRating: number;

  @Column({ type: 'int', default: 0 })
  totalReviews: number;

  @Column({ type: 'int', default: 0 })
  totalAppointments: number;

  // Payment and Banking
  @Column({ type: 'varchar', length: 255, nullable: true })
  stripeAccountId: string;

  @Column({ type: 'boolean', default: false })
  stripeAccountVerified: boolean;

  @Column({ type: 'json', nullable: true })
  acceptedPaymentMethods: string[]; // ['card', 'cash', 'check', 'insurance']

  // Availability Settings
  @Column({ type: 'int', default: 30 })
  appointmentDuration: number; // default appointment duration in minutes

  @Column({ type: 'int', default: 60 })
  advanceBookingDays: number; // how many days in advance can appointments be booked

  @Column({ type: 'int', default: 24 })
  cancellationHours: number; // minimum hours before appointment for cancellation

  @Column({ type: 'boolean', default: true })
  autoAcceptAppointments: boolean;

  // Notification Preferences
  @Column({ type: 'boolean', default: true })
  emailNotifications: boolean;

  @Column({ type: 'boolean', default: true })
  smsNotifications: boolean;

  @Column({ type: 'boolean', default: true })
  appointmentReminders: boolean;

  // Documents and Verification
  @Column({ type: 'varchar', length: 500, nullable: true })
  licenseDocumentUrl: string;

  @Column({ type: 'varchar', length: 500, nullable: true })
  insuranceDocumentUrl: string;

  @Column({ type: 'varchar', length: 500, nullable: true })
  diplomaDocumentUrl: string;

  @Column({ type: 'json', nullable: true })
  additionalDocuments: {
    name: string;
    url: string;
    uploadedAt: Date;
  }[];

  // Timestamps
  @CreateDateColumn()
  createdAt: Date;

  @UpdateDateColumn()
  updatedAt: Date;

  // Foreign Keys
  @Column({ type: 'uuid' })
  userId: string;

  // Relations
  @OneToOne(() => User, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'userId' })
  user: User;

  @OneToMany(() => Appointment, (appointment) => appointment.veterinarian)
  appointments: Appointment[];

  @OneToMany(() => MedicalRecord, (medicalRecord) => medicalRecord.veterinarian)
  medicalRecords: MedicalRecord[];

  // Helper Methods
  isLicenseValid(): boolean {
    return new Date() < new Date(this.licenseExpiryDate);
  }

  canAcceptAppointments(): boolean {
    return (
      this.status === VetStatus.ACTIVE &&
      this.isVerified &&
      this.acceptsNewPatients &&
      this.isLicenseValid()
    );
  }

  getSpecialtyNames(): string[] {
    if (!this.specialties) return [];
    return this.specialties.map(specialty => 
      specialty.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
    );
  }

  isOpenOnDay(day: string): boolean {
    if (!this.workingHours || !this.workingHours[day.toLowerCase()]) {
      return false;
    }
    return this.workingHours[day.toLowerCase()].isOpen;
  }

  getWorkingHoursForDay(day: string): { open: string; close: string } | null {
    if (!this.isOpenOnDay(day)) return null;
    const hours = this.workingHours[day.toLowerCase()];
    return { open: hours.open, close: hours.close };
  }

  hasService(serviceName: string): boolean {
    if (!this.services) return false;
    return this.services.some(service => 
      service.name.toLowerCase().includes(serviceName.toLowerCase()) && service.isActive
    );
  }

  getServicePrice(serviceName: string): number | null {
    if (!this.services) return null;
    const service = this.services.find(s => 
      s.name.toLowerCase().includes(serviceName.toLowerCase()) && s.isActive
    );
    return service ? service.price : null;
  }

  calculateDistance(lat: number, lng: number): number {
    if (!this.latitude || !this.longitude) return Infinity;
    
    const R = 3959; // Earth's radius in miles
    const dLat = this.toRadians(lat - this.latitude);
    const dLng = this.toRadians(lng - this.longitude);
    
    const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
              Math.cos(this.toRadians(this.latitude)) * Math.cos(this.toRadians(lat)) *
              Math.sin(dLng / 2) * Math.sin(dLng / 2);
    
    const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    return R * c;
  }

  private toRadians(degrees: number): number {
    return degrees * (Math.PI / 180);
  }

  getFullAddress(): string {
    return `${this.clinicAddress}, ${this.clinicCity}, ${this.clinicState} ${this.clinicZipCode}`;
  }

  getRatingStars(): string {
    const rating = Math.round(this.averageRating);
    return '★'.repeat(rating) + '☆'.repeat(5 - rating);
  }

  isHighlyRated(): boolean {
    return this.averageRating >= 4.5 && this.totalReviews >= 10;
  }

  isExperienced(): boolean {
    return this.yearsOfExperience >= 5;
  }
}
