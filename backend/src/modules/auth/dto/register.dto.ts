import { IsEmail, IsString, MinLength, MaxLength, Matches, IsEnum, IsOptional, IsDateString } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';
import { UserRole } from '../../users/entities/user.entity';

export class RegisterDto {
  @ApiProperty({
    description: 'User email address',
    example: 'john.doe@example.com',
  })
  @IsEmail({}, { message: 'Please provide a valid email address' })
  email: string;

  @ApiProperty({
    description: 'User password (minimum 8 characters, must contain uppercase, lowercase, number, and special character)',
    example: 'SecurePass123!',
    minLength: 8,
  })
  @IsString()
  @MinLength(8, { message: 'Password must be at least 8 characters long' })
  @Matches(
    /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]/,
    {
      message: 'Password must contain at least one uppercase letter, one lowercase letter, one number, and one special character',
    },
  )
  password: string;

  @ApiProperty({
    description: 'User first name',
    example: 'John',
    maxLength: 100,
  })
  @IsString()
  @MaxLength(100, { message: 'First name cannot exceed 100 characters' })
  firstName: string;

  @ApiProperty({
    description: 'User last name',
    example: 'Doe',
    maxLength: 100,
  })
  @IsString()
  @MaxLength(100, { message: 'Last name cannot exceed 100 characters' })
  lastName: string;

  @ApiProperty({
    description: 'User role',
    enum: UserRole,
    example: UserRole.PET_OWNER,
    default: UserRole.PET_OWNER,
  })
  @IsEnum(UserRole, { message: 'Role must be either pet_owner or veterinarian' })
  @IsOptional()
  role?: UserRole = UserRole.PET_OWNER;

  @ApiProperty({
    description: 'Phone number (optional)',
    example: '+1234567890',
    required: false,
  })
  @IsString()
  @IsOptional()
  @Matches(/^\+?[1-9]\d{1,14}$/, { message: 'Please provide a valid phone number' })
  phoneNumber?: string;

  @ApiProperty({
    description: 'Date of birth (optional)',
    example: '1990-01-01',
    required: false,
  })
  @IsDateString({}, { message: 'Please provide a valid date of birth' })
  @IsOptional()
  dateOfBirth?: string;

  @ApiProperty({
    description: 'User address (optional)',
    example: '123 Main St, Anytown, ST 12345',
    required: false,
  })
  @IsString()
  @IsOptional()
  @MaxLength(255, { message: 'Address cannot exceed 255 characters' })
  address?: string;

  @ApiProperty({
    description: 'City (optional)',
    example: 'Anytown',
    required: false,
  })
  @IsString()
  @IsOptional()
  @MaxLength(100, { message: 'City cannot exceed 100 characters' })
  city?: string;

  @ApiProperty({
    description: 'State (optional)',
    example: 'CA',
    required: false,
  })
  @IsString()
  @IsOptional()
  @MaxLength(100, { message: 'State cannot exceed 100 characters' })
  state?: string;

  @ApiProperty({
    description: 'ZIP code (optional)',
    example: '12345',
    required: false,
  })
  @IsString()
  @IsOptional()
  @MaxLength(20, { message: 'ZIP code cannot exceed 20 characters' })
  zipCode?: string;

  @ApiProperty({
    description: 'Country (optional)',
    example: 'United States',
    required: false,
    default: 'United States',
  })
  @IsString()
  @IsOptional()
  @MaxLength(100, { message: 'Country cannot exceed 100 characters' })
  country?: string = 'United States';
}
