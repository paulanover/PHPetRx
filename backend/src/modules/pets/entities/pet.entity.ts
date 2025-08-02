import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  CreateDateColumn,
  UpdateDateColumn,
  ManyToOne,
  OneToMany,
  JoinColumn,
} from 'typeorm';
import { User } from '../../users/entities/user.entity';
import { Appointment } from '../../appointments/entities/appointment.entity';
import { MedicalRecord } from '../../medical-records/entities/medical-record.entity';

export enum PetSpecies {
  DOG = 'dog',
  CAT = 'cat',
  BIRD = 'bird',
  RABBIT = 'rabbit',
  HAMSTER = 'hamster',
  GUINEA_PIG = 'guinea_pig',
  FISH = 'fish',
  REPTILE = 'reptile',
  OTHER = 'other',
}

export enum PetGender {
  MALE = 'male',
  FEMALE = 'female',
  UNKNOWN = 'unknown',
}

export enum PetSize {
  EXTRA_SMALL = 'extra_small', // < 10 lbs
  SMALL = 'small',             // 10-25 lbs
  MEDIUM = 'medium',           // 26-60 lbs
  LARGE = 'large',             // 61-100 lbs
  EXTRA_LARGE = 'extra_large', // > 100 lbs
}

@Entity('pets')
export class Pet {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'varchar', length: 100 })
  name: string;

  @Column({ type: 'varchar' })
  species: PetSpecies;

  @Column({ type: 'varchar', length: 100, nullable: true })
  breed: string;

  @Column({ type: 'varchar', default: PetGender.UNKNOWN })
  gender: PetGender;

  @Column({ type: 'date', nullable: true })
  dateOfBirth: Date;

  @Column({ type: 'decimal', precision: 5, scale: 2, nullable: true })
  weight: number; // in pounds

  @Column({ type: 'varchar', nullable: true })
  size: PetSize;

  @Column({ type: 'varchar', length: 50, nullable: true })
  color: string;

  @Column({ type: 'varchar', length: 500, nullable: true })
  profilePictureUrl: string;

  @Column({ type: 'text', nullable: true })
  description: string;

  @Column({ type: 'boolean', default: false })
  isSpayedNeutered: boolean;

  @Column({ type: 'boolean', default: true })
  isActive: boolean;

  // Medical information
  @Column({ type: 'text', nullable: true })
  allergies: string;

  @Column({ type: 'text', nullable: true })
  medications: string;

  @Column({ type: 'text', nullable: true })
  medicalConditions: string;

  @Column({ type: 'text', nullable: true })
  specialNeeds: string;

  // Emergency contact
  @Column({ type: 'varchar', length: 255, nullable: true })
  emergencyContactName: string;

  @Column({ type: 'varchar', length: 20, nullable: true })
  emergencyContactPhone: string;

  // Microchip information
  @Column({ type: 'varchar', length: 50, nullable: true })
  microchipNumber: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  microchipCompany: string;

  // Insurance information
  @Column({ type: 'varchar', length: 255, nullable: true })
  insuranceProvider: string;

  @Column({ type: 'varchar', length: 100, nullable: true })
  insurancePolicyNumber: string;

  // Behavioral information
  @Column({ type: 'text', nullable: true })
  behaviorNotes: string;

  @Column({ type: 'boolean', default: false })
  isGoodWithChildren: boolean;

  @Column({ type: 'boolean', default: false })
  isGoodWithOtherPets: boolean;

  // Timestamps
  @CreateDateColumn()
  createdAt: Date;

  @UpdateDateColumn()
  updatedAt: Date;

  // Foreign keys
  @Column({ type: 'uuid' })
  ownerId: string;

  // Relations
  @ManyToOne(() => User, (user) => user.pets, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'ownerId' })
  owner: User;

  @OneToMany(() => Appointment, (appointment) => appointment.pet)
  appointments: Appointment[];

  @OneToMany(() => MedicalRecord, (medicalRecord) => medicalRecord.pet)
  medicalRecords: MedicalRecord[];

  // Helper methods
  getAge(): number | null {
    if (!this.dateOfBirth) return null;
    
    const today = new Date();
    const birthDate = new Date(this.dateOfBirth);
    let age = today.getFullYear() - birthDate.getFullYear();
    const monthDiff = today.getMonth() - birthDate.getMonth();
    
    if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < birthDate.getDate())) {
      age--;
    }
    
    return age;
  }

  getAgeInMonths(): number | null {
    if (!this.dateOfBirth) return null;
    
    const today = new Date();
    const birthDate = new Date(this.dateOfBirth);
    
    const yearDiff = today.getFullYear() - birthDate.getFullYear();
    const monthDiff = today.getMonth() - birthDate.getMonth();
    
    return yearDiff * 12 + monthDiff;
  }

  isAdult(): boolean {
    const ageInMonths = this.getAgeInMonths();
    if (!ageInMonths) return true; // Default to adult if age unknown
    
    // Different species have different maturity ages
    switch (this.species) {
      case PetSpecies.DOG:
        return ageInMonths >= 12; // 1 year
      case PetSpecies.CAT:
        return ageInMonths >= 12; // 1 year
      case PetSpecies.RABBIT:
        return ageInMonths >= 6; // 6 months
      case PetSpecies.HAMSTER:
        return ageInMonths >= 3; // 3 months
      case PetSpecies.GUINEA_PIG:
        return ageInMonths >= 4; // 4 months
      default:
        return ageInMonths >= 12; // Default to 1 year
    }
  }

  isPuppy(): boolean {
    return this.species === PetSpecies.DOG && !this.isAdult();
  }

  isKitten(): boolean {
    return this.species === PetSpecies.CAT && !this.isAdult();
  }

  getSizeCategory(): string {
    if (!this.weight) return 'Unknown';
    
    if (this.weight < 10) return 'Extra Small';
    if (this.weight <= 25) return 'Small';
    if (this.weight <= 60) return 'Medium';
    if (this.weight <= 100) return 'Large';
    return 'Extra Large';
  }

  hasAllergies(): boolean {
    return !!(this.allergies && this.allergies.trim().length > 0);
  }

  hasMedicalConditions(): boolean {
    return !!(this.medicalConditions && this.medicalConditions.trim().length > 0);
  }

  isOnMedication(): boolean {
    return !!(this.medications && this.medications.trim().length > 0);
  }

  hasSpecialNeeds(): boolean {
    return !!(this.specialNeeds && this.specialNeeds.trim().length > 0);
  }

  isMicrochipped(): boolean {
    return !!(this.microchipNumber && this.microchipNumber.trim().length > 0);
  }

  hasInsurance(): boolean {
    return !!(this.insuranceProvider && this.insuranceProvider.trim().length > 0);
  }
}
