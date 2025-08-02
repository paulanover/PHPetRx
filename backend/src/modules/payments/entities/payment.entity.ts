import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  CreateDateColumn,
  UpdateDateColumn,
  ManyToOne,
  OneToOne,
  JoinColumn,
  Index,
} from 'typeorm';
import { User } from '../../users/entities/user.entity';
import { Appointment } from '../../appointments/entities/appointment.entity';
import { Veterinarian } from '../../vets/entities/veterinarian.entity';

export enum PaymentStatus {
  PENDING = 'pending',
  PROCESSING = 'processing',
  COMPLETED = 'completed',
  FAILED = 'failed',
  CANCELLED = 'cancelled',
  REFUNDED = 'refunded',
  PARTIALLY_REFUNDED = 'partially_refunded',
  DISPUTED = 'disputed',
  CHARGEBACK = 'chargeback',
}

export enum PaymentMethod {
  CREDIT_CARD = 'credit_card',
  DEBIT_CARD = 'debit_card',
  BANK_TRANSFER = 'bank_transfer',
  DIGITAL_WALLET = 'digital_wallet',
  CASH = 'cash',
  CHECK = 'check',
  INSURANCE = 'insurance',
  OTHER = 'other',
}

export enum PaymentType {
  APPOINTMENT_FEE = 'appointment_fee',
  CONSULTATION_FEE = 'consultation_fee',
  EMERGENCY_FEE = 'emergency_fee',
  SURGERY_FEE = 'surgery_fee',
  MEDICATION = 'medication',
  DIAGNOSTIC_TEST = 'diagnostic_test',
  VACCINATION = 'vaccination',
  GROOMING = 'grooming',
  BOARDING = 'boarding',
  OTHER_SERVICE = 'other_service',
  DEPOSIT = 'deposit',
  CANCELLATION_FEE = 'cancellation_fee',
}

export enum RefundReason {
  APPOINTMENT_CANCELLED = 'appointment_cancelled',
  SERVICE_NOT_PROVIDED = 'service_not_provided',
  CUSTOMER_REQUEST = 'customer_request',
  BILLING_ERROR = 'billing_error',
  DUPLICATE_CHARGE = 'duplicate_charge',
  QUALITY_ISSUE = 'quality_issue',
  TECHNICAL_ERROR = 'technical_error',
  OTHER = 'other',
}

@Entity('payments')
@Index(['status'])
@Index(['paymentDate'])
@Index(['stripePaymentIntentId'], { unique: true })
export class Payment {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  // Basic payment information
  @Column({ type: 'decimal', precision: 10, scale: 2 })
  amount: number;

  @Column({ type: 'varchar', length: 10, default: 'USD' })
  currency: string;

  @Column({ type: 'varchar', default: PaymentStatus.PENDING })
  status: PaymentStatus;

  @Column({ type: 'varchar' })
  paymentMethod: PaymentMethod;

  @Column({ type: 'varchar' })
  paymentType: PaymentType;

  @Column({ type: 'datetime', nullable: true })
  paymentDate: Date;

  @Column({ type: 'text', nullable: true })
  description: string;

  // Stripe integration
  @Column({ type: 'varchar', length: 255, nullable: true, unique: true })
  stripePaymentIntentId: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  stripeChargeId: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  stripeCustomerId: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  stripePaymentMethodId: string;

  @Column({ type: 'json', nullable: true })
  stripeMetadata: Record<string, any>;

  // Fee breakdown
  @Column({ type: 'decimal', precision: 8, scale: 2, nullable: true })
  serviceFee: number; // Platform fee

  @Column({ type: 'decimal', precision: 8, scale: 2, nullable: true })
  processingFee: number; // Stripe/payment processor fee

  @Column({ type: 'decimal', precision: 8, scale: 2, nullable: true })
  netAmount: number; // Amount after fees

  @Column({ type: 'decimal', precision: 3, scale: 2, nullable: true })
  serviceFeePercentage: number; // e.g., 0.05 for 5%

  // Tax information
  @Column({ type: 'decimal', precision: 8, scale: 2, nullable: true })
  taxAmount: number;

  @Column({ type: 'decimal', precision: 5, scale: 4, nullable: true })
  taxRate: number; // e.g., 0.0825 for 8.25%

  @Column({ type: 'varchar', length: 100, nullable: true })
  taxType: string; // 'sales_tax', 'vat', etc.

  // Billing information
  @Column({ type: 'varchar', length: 255, nullable: true })
  billingName: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  billingEmail: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  billingAddress: string;

  @Column({ type: 'varchar', length: 100, nullable: true })
  billingCity: string;

  @Column({ type: 'varchar', length: 100, nullable: true })
  billingState: string;

  @Column({ type: 'varchar', length: 20, nullable: true })
  billingZipCode: string;

  @Column({ type: 'varchar', length: 100, nullable: true })
  billingCountry: string;

  // Card information (last 4 digits only for security)
  @Column({ type: 'varchar', length: 4, nullable: true })
  cardLast4: string;

  @Column({ type: 'varchar', length: 20, nullable: true })
  cardBrand: string; // 'visa', 'mastercard', 'amex', etc.

  @Column({ type: 'varchar', length: 2, nullable: true })
  cardExpMonth: string;

  @Column({ type: 'varchar', length: 4, nullable: true })
  cardExpYear: string;

  // Receipt and invoice
  @Column({ type: 'varchar', length: 100, nullable: true })
  receiptNumber: string;

  @Column({ type: 'varchar', length: 500, nullable: true })
  receiptUrl: string;

  @Column({ type: 'varchar', length: 100, nullable: true })
  invoiceNumber: string;

  @Column({ type: 'varchar', length: 500, nullable: true })
  invoiceUrl: string;

  // Refund information
  @Column({ type: 'decimal', precision: 10, scale: 2, default: 0 })
  refundedAmount: number;

  @Column({ type: 'datetime', nullable: true })
  refundedAt: Date;

  @Column({ type: 'varchar', nullable: true })
  refundReason: RefundReason;

  @Column({ type: 'text', nullable: true })
  refundNotes: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  refundedBy: string; // User ID who processed the refund

  @Column({ type: 'json', nullable: true })
  refundHistory: {
    amount: number;
    reason: RefundReason;
    processedAt: Date;
    processedBy: string;
    stripeRefundId: string;
    notes: string;
  }[];

  // Dispute information
  @Column({ type: 'boolean', default: false })
  isDisputed: boolean;

  @Column({ type: 'datetime', nullable: true })
  disputedAt: Date;

  @Column({ type: 'varchar', length: 255, nullable: true })
  disputeId: string;

  @Column({ type: 'text', nullable: true })
  disputeReason: string;

  @Column({ type: 'varchar', length: 50, nullable: true })
  disputeStatus: string;

  // Failure information
  @Column({ type: 'varchar', length: 255, nullable: true })
  failureCode: string;

  @Column({ type: 'text', nullable: true })
  failureMessage: string;

  @Column({ type: 'int', default: 0 })
  retryCount: number;

  @Column({ type: 'datetime', nullable: true })
  lastRetryAt: Date;

  // Payout information (for veterinarians)
  @Column({ type: 'boolean', default: false })
  isPaidOut: boolean;

  @Column({ type: 'datetime', nullable: true })
  paidOutAt: Date;

  @Column({ type: 'varchar', length: 255, nullable: true })
  payoutId: string;

  @Column({ type: 'decimal', precision: 10, scale: 2, nullable: true })
  payoutAmount: number;

  // Metadata and notes
  @Column({ type: 'json', nullable: true })
  metadata: Record<string, any>;

  @Column({ type: 'text', nullable: true })
  internalNotes: string;

  @Column({ type: 'varchar', length: 45, nullable: true })
  ipAddress: string;

  @Column({ type: 'text', nullable: true })
  userAgent: string;

  // Timestamps
  @CreateDateColumn()
  createdAt: Date;

  @UpdateDateColumn()
  updatedAt: Date;

  // Foreign Keys
  @Column({ type: 'uuid' })
  userId: string;

  @Column({ type: 'uuid', nullable: true })
  appointmentId: string;

  @Column({ type: 'uuid' })
  veterinarianId: string;

  // Relations
  @ManyToOne(() => User, (user) => user.payments, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'userId' })
  user: User;

  @OneToOne(() => Appointment, (appointment) => appointment.payment, { 
    onDelete: 'SET NULL' 
  })
  @JoinColumn({ name: 'appointmentId' })
  appointment: Appointment;

  @ManyToOne(() => Veterinarian, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'veterinarianId' })
  veterinarian: Veterinarian;

  // Helper Methods
  isSuccessful(): boolean {
    return this.status === PaymentStatus.COMPLETED;
  }

  isFailed(): boolean {
    return [PaymentStatus.FAILED, PaymentStatus.CANCELLED].includes(this.status);
  }

  isPending(): boolean {
    return [PaymentStatus.PENDING, PaymentStatus.PROCESSING].includes(this.status);
  }

  canBeRefunded(): boolean {
    return (
      this.status === PaymentStatus.COMPLETED &&
      this.refundedAmount < this.amount &&
      !this.isDisputed
    );
  }

  getRemainingRefundAmount(): number {
    return this.amount - this.refundedAmount;
  }

  isFullyRefunded(): boolean {
    return this.refundedAmount >= this.amount;
  }

  isPartiallyRefunded(): boolean {
    return this.refundedAmount > 0 && this.refundedAmount < this.amount;
  }

  getNetAmountAfterFees(): number {
    return this.amount - (this.serviceFee || 0) - (this.processingFee || 0);
  }

  getFormattedAmount(): string {
    return new Intl.NumberFormat('en-US', {
      style: 'currency',
      currency: this.currency,
    }).format(this.amount);
  }

  getFormattedRefundedAmount(): string {
    return new Intl.NumberFormat('en-US', {
      style: 'currency',
      currency: this.currency,
    }).format(this.refundedAmount);
  }

  getStatusColor(): string {
    switch (this.status) {
      case PaymentStatus.COMPLETED:
        return '#4CAF50'; // Green
      case PaymentStatus.PENDING:
        return '#FF9800'; // Orange
      case PaymentStatus.PROCESSING:
        return '#2196F3'; // Blue
      case PaymentStatus.FAILED:
        return '#F44336'; // Red
      case PaymentStatus.CANCELLED:
        return '#9E9E9E'; // Gray
      case PaymentStatus.REFUNDED:
        return '#9C27B0'; // Purple
      case PaymentStatus.DISPUTED:
        return '#E91E63'; // Pink
      default:
        return '#607D8B'; // Blue Gray
    }
  }

  getPaymentMethodDisplayName(): string {
    switch (this.paymentMethod) {
      case PaymentMethod.CREDIT_CARD:
        return 'Credit Card';
      case PaymentMethod.DEBIT_CARD:
        return 'Debit Card';
      case PaymentMethod.BANK_TRANSFER:
        return 'Bank Transfer';
      case PaymentMethod.DIGITAL_WALLET:
        return 'Digital Wallet';
      case PaymentMethod.CASH:
        return 'Cash';
      case PaymentMethod.CHECK:
        return 'Check';
      case PaymentMethod.INSURANCE:
        return 'Insurance';
      default:
        return 'Other';
    }
  }

  getCardDisplayName(): string {
    if (!this.cardBrand || !this.cardLast4) return '';
    const brand = this.cardBrand.charAt(0).toUpperCase() + this.cardBrand.slice(1);
    return `${brand} ending in ${this.cardLast4}`;
  }

  getDaysUntilRefundDeadline(): number {
    if (!this.paymentDate) return 0;
    
    const refundDeadline = new Date(this.paymentDate);
    refundDeadline.setDate(refundDeadline.getDate() + 180); // 180 days for most payment methods
    
    const today = new Date();
    const diffTime = refundDeadline.getTime() - today.getTime();
    return Math.ceil(diffTime / (1000 * 60 * 60 * 24));
  }

  canRetry(): boolean {
    return (
      this.status === PaymentStatus.FAILED &&
      this.retryCount < 3 &&
      this.failureCode !== 'card_declined'
    );
  }

  needsPayout(): boolean {
    return (
      this.status === PaymentStatus.COMPLETED &&
      !this.isPaidOut &&
      !this.isDisputed &&
      this.refundedAmount === 0
    );
  }

  getProcessingTime(): number | null {
    if (!this.paymentDate || !this.createdAt) return null;
    
    const diffTime = this.paymentDate.getTime() - this.createdAt.getTime();
    return Math.round(diffTime / 1000); // seconds
  }
}
