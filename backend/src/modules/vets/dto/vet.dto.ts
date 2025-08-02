import { IsEmail, IsString, IsOptional, IsBoolean, IsNumber, IsDateString, IsArray, Min, Max } from 'class-validator';
import { ApiProperty, ApiPropertyOptional, PartialType } from '@nestjs/swagger';
import { Transform } from 'class-transformer';
import { ClinicType } from '../entities/veterinarian.entity';

export class CreateVetDto {
  @ApiProperty({ description: 'First name of the veterinarian' })
  @IsString()
  firstName: string;

  @ApiProperty({ description: 'Last name of the veterinarian' })
  @IsString()
  lastName: string;

  @ApiProperty({ description: 'Email address' })
  @IsEmail()
  email: string;

  @ApiProperty({ description: 'Phone number' })
  @IsString()
  phoneNumber: string;

  @ApiProperty({ description: 'License number' })
  @IsString()
  licenseNumber: string;

  @ApiProperty({ description: 'License state' })
  @IsString()
  licenseState: string;

  @ApiProperty({ description: 'License expiry date' })
  @IsDateString()
  licenseExpiryDate: string;

  @ApiPropertyOptional({ description: 'Professional bio' })
  @IsOptional()
  @IsString()
  bio?: string;

  @ApiPropertyOptional({ description: 'Years of experience' })
  @IsOptional()
  @IsNumber()
  @Min(0)
  yearsOfExperience?: number;

  @ApiPropertyOptional({ description: 'Education details' })
  @IsOptional()
  @IsString()
  education?: string;

  @ApiPropertyOptional({ description: 'Certifications' })
  @IsOptional()
  @IsString()
  certifications?: string;

  @ApiPropertyOptional({ description: 'Specialties' })
  @IsOptional()
  @IsArray()
  @IsString({ each: true })
  specialties?: string[];

  @ApiProperty({ description: 'Clinic name' })
  @IsString()
  clinicName: string;

  @ApiPropertyOptional({ description: 'Clinic type', enum: ClinicType })
  @IsOptional()
  @IsString()
  clinicType?: ClinicType;

  @ApiProperty({ description: 'Clinic address' })
  @IsString()
  clinicAddress: string;

  @ApiProperty({ description: 'Clinic city' })
  @IsString()
  clinicCity: string;

  @ApiProperty({ description: 'Clinic state' })
  @IsString()
  clinicState: string;

  @ApiProperty({ description: 'Clinic ZIP code' })
  @IsString()
  clinicZipCode: string;

  @ApiPropertyOptional({ description: 'Clinic phone number' })
  @IsOptional()
  @IsString()
  clinicPhoneNumber?: string;

  @ApiPropertyOptional({ description: 'Clinic website' })
  @IsOptional()
  @IsString()
  clinicWebsite?: string;

  @ApiPropertyOptional({ description: 'Accepts new patients' })
  @IsOptional()
  @IsBoolean()
  acceptsNewPatients?: boolean;

  @ApiPropertyOptional({ description: 'Emergency services available' })
  @IsOptional()
  @IsBoolean()
  emergencyServices?: boolean;

  @ApiPropertyOptional({ description: 'Consultation fee' })
  @IsOptional()
  @IsNumber()
  @Min(0)
  consultationFee?: number;

  @ApiPropertyOptional({ description: 'Emergency fee' })
  @IsOptional()
  @IsNumber()
  @Min(0)
  emergencyFee?: number;
}

export class UpdateVetDto extends PartialType(CreateVetDto) {}

export class VetSearchDto {
  @ApiPropertyOptional({ description: 'Page number', default: 1 })
  @IsOptional()
  @Transform(({ value }) => parseInt(value))
  @IsNumber()
  @Min(1)
  page?: number = 1;

  @ApiPropertyOptional({ description: 'Items per page', default: 20 })
  @IsOptional()
  @Transform(({ value }) => parseInt(value))
  @IsNumber()
  @Min(1)
  @Max(100)
  limit?: number = 20;

  @ApiPropertyOptional({ description: 'Search term for name, clinic, or bio' })
  @IsOptional()
  @IsString()
  search?: string;

  @ApiPropertyOptional({ description: 'Filter by specialties' })
  @IsOptional()
  @IsArray()
  @IsString({ each: true })
  specialties?: string[];

  @ApiPropertyOptional({ description: 'Filter by city' })
  @IsOptional()
  @IsString()
  city?: string;

  @ApiPropertyOptional({ description: 'Filter by state' })
  @IsOptional()
  @IsString()
  state?: string;

  @ApiPropertyOptional({ description: 'Filter by ZIP code' })
  @IsOptional()
  @IsString()
  zipCode?: string;

  @ApiPropertyOptional({ description: 'Filter by clinic type', enum: ClinicType })
  @IsOptional()
  @IsString()
  clinicType?: ClinicType;

  @ApiPropertyOptional({ description: 'Minimum rating' })
  @IsOptional()
  @Transform(({ value }) => parseFloat(value))
  @IsNumber()
  @Min(0)
  @Max(5)
  minRating?: number;

  @ApiPropertyOptional({ description: 'Maximum distance in miles' })
  @IsOptional()
  @Transform(({ value }) => parseFloat(value))
  @IsNumber()
  @Min(0)
  maxDistance?: number;

  @ApiPropertyOptional({ description: 'User latitude for distance calculation' })
  @IsOptional()
  @Transform(({ value }) => parseFloat(value))
  @IsNumber()
  latitude?: number;

  @ApiPropertyOptional({ description: 'User longitude for distance calculation' })
  @IsOptional()
  @Transform(({ value }) => parseFloat(value))
  @IsNumber()
  longitude?: number;

  @ApiPropertyOptional({ description: 'Filter by accepting new patients' })
  @IsOptional()
  @Transform(({ value }) => value === 'true')
  @IsBoolean()
  isAcceptingNewPatients?: boolean;

  @ApiPropertyOptional({ description: 'Filter by emergency availability' })
  @IsOptional()
  @Transform(({ value }) => value === 'true')
  @IsBoolean()
  isEmergencyAvailable?: boolean;
}

export class VetAvailabilityDto {
  @ApiPropertyOptional({ description: 'Weekly schedule JSON' })
  @IsOptional()
  weeklySchedule?: any;

  @ApiPropertyOptional({ description: 'Available time slots JSON' })
  @IsOptional()
  timeSlots?: any;

  @ApiPropertyOptional({ description: 'Accepting new patients' })
  @IsOptional()
  @IsBoolean()
  isAcceptingNewPatients?: boolean;

  @ApiPropertyOptional({ description: 'Emergency services available' })
  @IsOptional()
  @IsBoolean()
  isEmergencyAvailable?: boolean;
}
