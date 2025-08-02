import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  CreateDateColumn,
  UpdateDateColumn,
  ManyToOne,
  JoinColumn,
  Index,
} from 'typeorm';
import { Pet } from '../../pets/entities/pet.entity';
import { Veterinarian } from '../../vets/entities/veterinarian.entity';
import { Appointment } from '../../appointments/entities/appointment.entity';

export enum RecordType {
  EXAMINATION = 'examination',
  VACCINATION = 'vaccination',
  SURGERY = 'surgery',
  DIAGNOSTIC = 'diagnostic',
  TREATMENT = 'treatment',
  PRESCRIPTION = 'prescription',
  LAB_RESULT = 'lab_result',
  IMAGING = 'imaging',
  DENTAL = 'dental',
  EMERGENCY = 'emergency',
  FOLLOW_UP = 'follow_up',
  OTHER = 'other',
}

export enum RecordStatus {
  DRAFT = 'draft',
  ACTIVE = 'active',
  ARCHIVED = 'archived',
  DELETED = 'deleted',
}

export enum VaccinationType {
  RABIES = 'rabies',
  DHPP = 'dhpp', // Distemper, Hepatitis, Parvovirus, Parainfluenza
  BORDETELLA = 'bordetella',
  LYME = 'lyme',
  FVRCP = 'fvrcp', // Feline Viral Rhinotracheitis, Calicivirus, Panleukopenia
  FeLV = 'felv', // Feline Leukemia
  FIV = 'fiv', // Feline Immunodeficiency Virus
  OTHER = 'other',
}

@Entity('medical_records')
@Index(['petId', 'recordDate'])
@Index(['recordType'])
@Index(['status'])
export class MedicalRecord {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  // Basic record information
  @Column({ type: 'date' })
  recordDate: Date;

  @Column({ type: 'varchar' })
  recordType: RecordType;

  @Column({ type: 'varchar', default: RecordStatus.ACTIVE })
  status: RecordStatus;

  @Column({ type: 'varchar', length: 255 })
  title: string;

  @Column({ type: 'text', nullable: true })
  description: string;

  @Column({ type: 'text', nullable: true })
  notes: string;

  // Clinical information
  @Column({ type: 'text', nullable: true })
  symptoms: string;

  @Column({ type: 'text', nullable: true })
  diagnosis: string;

  @Column({ type: 'text', nullable: true })
  treatment: string;

  @Column({ type: 'text', nullable: true })
  recommendations: string;

  // Physical examination data
  @Column({ type: 'decimal', precision: 5, scale: 2, nullable: true })
  weight: number; // in pounds

  @Column({ type: 'decimal', precision: 5, scale: 2, nullable: true })
  temperature: number; // in Fahrenheit

  @Column({ type: 'int', nullable: true })
  heartRate: number; // beats per minute

  @Column({ type: 'int', nullable: true })
  respiratoryRate: number; // breaths per minute

  @Column({ type: 'varchar', length: 20, nullable: true })
  bloodPressure: string; // e.g., "120/80"

  @Column({ type: 'text', nullable: true })
  physicalExamFindings: string;

  // Vaccination specific fields
  @Column({ type: 'varchar', nullable: true })
  vaccinationType: VaccinationType;

  @Column({ type: 'varchar', length: 255, nullable: true })
  vaccineManufacturer: string;

  @Column({ type: 'varchar', length: 100, nullable: true })
  vaccineLotNumber: string;

  @Column({ type: 'date', nullable: true })
  vaccineExpiryDate: Date;

  @Column({ type: 'date', nullable: true })
  nextVaccinationDue: Date;

  @Column({ type: 'text', nullable: true })
  vaccineReactions: string;

  // Prescription information
  @Column({ type: 'json', nullable: true })
  prescriptions: {
    medicationName: string;
    dosage: string;
    frequency: string;
    duration: string;
    instructions: string;
    prescribedDate: Date;
    refillsRemaining: number;
  }[];

  // Laboratory results
  @Column({ type: 'json', nullable: true })
  labResults: {
    testName: string;
    result: string;
    normalRange: string;
    units: string;
    isAbnormal: boolean;
    notes: string;
  }[];

  // Imaging results
  @Column({ type: 'json', nullable: true })
  imagingResults: {
    type: string; // 'x-ray', 'ultrasound', 'mri', 'ct'
    bodyPart: string;
    findings: string;
    imageUrls: string[];
  }[];

  // Surgery specific fields
  @Column({ type: 'varchar', length: 255, nullable: true })
  surgeryType: string;

  @Column({ type: 'text', nullable: true })
  surgicalProcedure: string;

  @Column({ type: 'text', nullable: true })
  anesthesiaUsed: string;

  @Column({ type: 'text', nullable: true })
  surgicalNotes: string;

  @Column({ type: 'text', nullable: true })
  postOpInstructions: string;

  @Column({ type: 'date', nullable: true })
  sutureRemovalDate: Date;

  // Follow-up information
  @Column({ type: 'boolean', default: false })
  requiresFollowUp: boolean;

  @Column({ type: 'date', nullable: true })
  followUpDate: Date;

  @Column({ type: 'text', nullable: true })
  followUpInstructions: string;

  @Column({ type: 'boolean', default: false })
  followUpCompleted: boolean;

  // Attachments and documents
  @Column({ type: 'json', nullable: true })
  attachments: {
    fileName: string;
    fileUrl: string;
    fileType: string;
    fileSize: number;
    uploadedAt: Date;
    description: string;
  }[];

  // Cost information
  @Column({ type: 'decimal', precision: 8, scale: 2, nullable: true })
  cost: number;

  @Column({ type: 'varchar', length: 10, default: 'USD' })
  currency: string;

  // Emergency specific fields
  @Column({ type: 'boolean', default: false })
  isEmergency: boolean;

  @Column({ type: 'varchar', length: 50, nullable: true })
  emergencySeverity: string; // 'mild', 'moderate', 'severe', 'critical'

  @Column({ type: 'text', nullable: true })
  emergencyTreatment: string;

  // Sharing and privacy
  @Column({ type: 'boolean', default: true })
  isVisibleToOwner: boolean;

  @Column({ type: 'boolean', default: false })
  isSharedWithOtherVets: boolean;

  @Column({ type: 'json', nullable: true })
  sharedWith: {
    veterinarianId: string;
    sharedAt: Date;
    sharedBy: string;
    purpose: string;
  }[];

  // Quality and verification
  @Column({ type: 'boolean', default: false })
  isVerified: boolean;

  @Column({ type: 'varchar', length: 255, nullable: true })
  verifiedBy: string;

  @Column({ type: 'datetime', nullable: true })
  verifiedAt: Date;

  // Timestamps
  @CreateDateColumn()
  createdAt: Date;

  @UpdateDateColumn()
  updatedAt: Date;

  // Foreign Keys
  @Column({ type: 'uuid' })
  petId: string;

  @Column({ type: 'uuid' })
  veterinarianId: string;

  @Column({ type: 'uuid', nullable: true })
  appointmentId: string;

  // Relations
  @ManyToOne(() => Pet, (pet) => pet.medicalRecords, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'petId' })
  pet: Pet;

  @ManyToOne(() => Veterinarian, (vet) => vet.medicalRecords, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'veterinarianId' })
  veterinarian: Veterinarian;

  @ManyToOne(() => Appointment, (appointment) => appointment.medicalRecords, { 
    onDelete: 'SET NULL' 
  })
  @JoinColumn({ name: 'appointmentId' })
  appointment: Appointment;

  // Helper Methods
  isRecent(): boolean {
    const thirtyDaysAgo = new Date();
    thirtyDaysAgo.setDate(thirtyDaysAgo.getDate() - 30);
    return new Date(this.recordDate) > thirtyDaysAgo;
  }

  isVaccination(): boolean {
    return this.recordType === RecordType.VACCINATION;
  }

  isPrescription(): boolean {
    return this.recordType === RecordType.PRESCRIPTION;
  }

  hasAttachments(): boolean {
    return this.attachments && this.attachments.length > 0;
  }

  getAttachmentCount(): number {
    return this.attachments ? this.attachments.length : 0;
  }

  hasLabResults(): boolean {
    return this.labResults && this.labResults.length > 0;
  }

  hasAbnormalLabResults(): boolean {
    if (!this.labResults) return false;
    return this.labResults.some(result => result.isAbnormal);
  }

  hasPrescriptions(): boolean {
    return this.prescriptions && this.prescriptions.length > 0;
  }

  getActivePrescriptions(): any[] {
    if (!this.prescriptions) return [];
    
    const now = new Date();
    return this.prescriptions.filter(prescription => {
      const prescribedDate = new Date(prescription.prescribedDate);
      const durationDays = this.parseDuration(prescription.duration);
      const endDate = new Date(prescribedDate);
      endDate.setDate(endDate.getDate() + durationDays);
      
      return now <= endDate && prescription.refillsRemaining > 0;
    });
  }

  private parseDuration(duration: string): number {
    // Parse duration string like "7 days", "2 weeks", "1 month"
    const match = duration.match(/(\d+)\s*(day|week|month)s?/i);
    if (!match) return 0;
    
    const value = parseInt(match[1]);
    const unit = match[2].toLowerCase();
    
    switch (unit) {
      case 'day':
        return value;
      case 'week':
        return value * 7;
      case 'month':
        return value * 30;
      default:
        return 0;
    }
  }

  isVaccinationDue(): boolean {
    if (!this.nextVaccinationDue) return false;
    return new Date(this.nextVaccinationDue) <= new Date();
  }

  needsFollowUp(): boolean {
    if (!this.requiresFollowUp || this.followUpCompleted) return false;
    if (!this.followUpDate) return true;
    return new Date(this.followUpDate) <= new Date();
  }

  getRecordAge(): number {
    const now = new Date();
    const recordDate = new Date(this.recordDate);
    const diffTime = Math.abs(now.getTime() - recordDate.getTime());
    return Math.ceil(diffTime / (1000 * 60 * 60 * 24)); // days
  }

  getFormattedDate(): string {
    return new Date(this.recordDate).toLocaleDateString();
  }

  getRecordTypeDisplayName(): string {
    return this.recordType.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase());
  }

  getSeverityColor(): string {
    if (this.isEmergency) {
      switch (this.emergencySeverity) {
        case 'critical':
          return '#E91E63'; // Pink
        case 'severe':
          return '#F44336'; // Red
        case 'moderate':
          return '#FF9800'; // Orange
        case 'mild':
          return '#FFC107'; // Amber
        default:
          return '#F44336'; // Red (default for emergency)
      }
    }
    
    if (this.hasAbnormalLabResults()) {
      return '#FF5722'; // Deep Orange
    }
    
    return '#4CAF50'; // Green (normal)
  }

  canBeShared(): boolean {
    return this.status === RecordStatus.ACTIVE && this.isVerified;
  }

  isSharedWith(veterinarianId: string): boolean {
    if (!this.sharedWith) return false;
    return this.sharedWith.some(share => share.veterinarianId === veterinarianId);
  }
}
