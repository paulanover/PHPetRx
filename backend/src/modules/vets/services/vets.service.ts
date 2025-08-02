import { Injectable, NotFoundException, ConflictException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Veterinarian, VetStatus } from '../entities/veterinarian.entity';
import { CreateVetDto, UpdateVetDto, VetSearchDto, VetAvailabilityDto } from '../dto/vet.dto';

@Injectable()
export class VetsService {
  constructor(
    @InjectRepository(Veterinarian)
    private readonly vetRepository: Repository<Veterinarian>,
  ) {}

  /**
   * Find all veterinarians with optional filtering
   */
  async findAll(searchDto?: VetSearchDto): Promise<{
    vets: Veterinarian[];
    total: number;
    page: number;
    limit: number;
    totalPages: number;
  }> {
    const queryBuilder = this.vetRepository.createQueryBuilder('vet')
      .leftJoinAndSelect('vet.user', 'user')
      .where('vet.status = :status', { status: VetStatus.ACTIVE })
      .andWhere('vet.isVerified = :isVerified', { isVerified: true });

    // Apply search filters
    if (searchDto?.search) {
      queryBuilder.andWhere(
        '(user.firstName LIKE :search OR user.lastName LIKE :search OR vet.clinicName LIKE :search OR vet.professionalBio LIKE :search)',
        { search: `%${searchDto.search}%` }
      );
    }

    if (searchDto?.specialties && searchDto.specialties.length > 0) {
      // For JSON column search in SQLite
      const specialtyConditions = searchDto.specialties.map((specialty, index) => {
        queryBuilder.setParameter(`specialty${index}`, `%"${specialty}"%`);
        return `vet.specialties LIKE :specialty${index}`;
      });
      queryBuilder.andWhere(`(${specialtyConditions.join(' OR ')})`);
    }

    if (searchDto?.city) {
      queryBuilder.andWhere('vet.clinicCity LIKE :city', { city: `%${searchDto.city}%` });
    }

    if (searchDto?.state) {
      queryBuilder.andWhere('vet.clinicState = :state', { state: searchDto.state });
    }

    if (searchDto?.zipCode) {
      queryBuilder.andWhere('vet.clinicZipCode = :zipCode', { zipCode: searchDto.zipCode });
    }

    if (searchDto?.clinicType) {
      queryBuilder.andWhere('vet.clinicType = :clinicType', { clinicType: searchDto.clinicType });
    }

    if (searchDto?.minRating) {
      queryBuilder.andWhere('vet.averageRating >= :minRating', { minRating: searchDto.minRating });
    }

    if (searchDto?.isAcceptingNewPatients !== undefined) {
      queryBuilder.andWhere('vet.acceptsNewPatients = :acceptsNewPatients', { 
        acceptsNewPatients: searchDto.isAcceptingNewPatients 
      });
    }

    if (searchDto?.isEmergencyAvailable !== undefined) {
      queryBuilder.andWhere('vet.acceptsEmergencies = :acceptsEmergencies', { 
        acceptsEmergencies: searchDto.isEmergencyAvailable 
      });
    }

    // Distance-based filtering (simplified for SQLite)
    if (searchDto?.maxDistance && searchDto?.latitude && searchDto?.longitude) {
      // Note: This is a simplified distance calculation
      // For production, consider using PostGIS or a more sophisticated solution
      queryBuilder.andWhere('vet.latitude IS NOT NULL AND vet.longitude IS NOT NULL');
    }

    // Pagination
    const page = searchDto?.page || 1;
    const limit = searchDto?.limit || 20;
    const skip = (page - 1) * limit;

    queryBuilder
      .orderBy('vet.averageRating', 'DESC')
      .addOrderBy('vet.totalReviews', 'DESC')
      .addOrderBy('vet.createdAt', 'DESC')
      .skip(skip)
      .take(limit);

    const [vets, total] = await queryBuilder.getManyAndCount();
    const totalPages = Math.ceil(total / limit);

    return {
      vets,
      total,
      page,
      limit,
      totalPages,
    };
  }

  /**
   * Find a veterinarian by ID
   */
  async findOne(id: string): Promise<Veterinarian> {
    const vet = await this.vetRepository.findOne({
      where: { id },
      relations: ['user'],
    });

    if (!vet) {
      throw new NotFoundException('Veterinarian not found');
    }

    return vet;
  }

  /**
   * Create a new veterinarian profile
   */
  async create(createVetDto: CreateVetDto, userId: string): Promise<Veterinarian> {
    // Check if user already has a vet profile
    const existingVet = await this.vetRepository.findOne({
      where: { userId },
    });

    if (existingVet) {
      throw new ConflictException('User already has a veterinarian profile');
    }

    // Check if license number is already taken
    const existingLicense = await this.vetRepository.findOne({
      where: { licenseNumber: createVetDto.licenseNumber },
    });

    if (existingLicense) {
      throw new ConflictException('License number already exists');
    }

    // Map DTO properties to entity properties
    const vetData: Partial<Veterinarian> = {
      licenseNumber: createVetDto.licenseNumber,
      licenseState: createVetDto.licenseState,
      licenseExpiryDate: new Date(createVetDto.licenseExpiryDate),
      specialties: createVetDto.specialties as any[], // JSON field
      yearsOfExperience: createVetDto.yearsOfExperience || 0,
      professionalBio: createVetDto.bio,
      certifications: createVetDto.certifications,
      clinicName: createVetDto.clinicName,
      clinicType: createVetDto.clinicType,
      clinicAddress: createVetDto.clinicAddress,
      clinicCity: createVetDto.clinicCity,
      clinicState: createVetDto.clinicState,
      clinicZipCode: createVetDto.clinicZipCode,
      clinicPhone: createVetDto.clinicPhoneNumber,
      clinicWebsite: createVetDto.clinicWebsite,
      acceptsNewPatients: createVetDto.acceptsNewPatients ?? true,
      acceptsEmergencies: createVetDto.emergencyServices ?? true,
      consultationFee: createVetDto.consultationFee,
      emergencyFee: createVetDto.emergencyFee,
      userId,
      status: VetStatus.PENDING_VERIFICATION,
      isVerified: false,
      averageRating: 0,
      totalReviews: 0,
      totalAppointments: 0,
    };

    const vet = this.vetRepository.create(vetData);
    return await this.vetRepository.save(vet);
  }

  /**
   * Update veterinarian profile
   */
  async update(id: string, updateVetDto: UpdateVetDto): Promise<Veterinarian> {
    const vet = await this.findOne(id);

    // If license number is being updated, check for conflicts
    if (updateVetDto.licenseNumber && updateVetDto.licenseNumber !== vet.licenseNumber) {
      const existingLicense = await this.vetRepository.findOne({
        where: { licenseNumber: updateVetDto.licenseNumber },
      });

      if (existingLicense) {
        throw new ConflictException('License number already exists');
      }
    }

    Object.assign(vet, updateVetDto);
    return await this.vetRepository.save(vet);
  }

  /**
   * Delete veterinarian profile
   */
  async remove(id: string): Promise<void> {
    const vet = await this.findOne(id);
    await this.vetRepository.remove(vet);
  }

  /**
   * Find veterinarian by user ID
   */
  async findByUserId(userId: string): Promise<Veterinarian | null> {
    return await this.vetRepository.findOne({
      where: { userId },
      relations: ['user'],
    });
  }

  /**
   * Verify a veterinarian
   */
  async verify(id: string, verifiedBy: string): Promise<Veterinarian> {
    const vet = await this.findOne(id);
    
    vet.isVerified = true;
    vet.status = VetStatus.ACTIVE;
    vet.verifiedAt = new Date();
    vet.verifiedBy = verifiedBy;

    return await this.vetRepository.save(vet);
  }

  /**
   * Suspend a veterinarian
   */
  async suspend(id: string): Promise<Veterinarian> {
    const vet = await this.findOne(id);
    vet.status = VetStatus.SUSPENDED;
    return await this.vetRepository.save(vet);
  }

  /**
   * Reactivate a veterinarian
   */
  async reactivate(id: string): Promise<Veterinarian> {
    const vet = await this.findOne(id);
    vet.status = VetStatus.ACTIVE;
    return await this.vetRepository.save(vet);
  }

  /**
   * Update veterinarian availability
   */
  async updateAvailability(id: string, availabilityDto: VetAvailabilityDto): Promise<Veterinarian> {
    const vet = await this.findOne(id);

    if (availabilityDto.weeklySchedule) {
      vet.workingHours = availabilityDto.weeklySchedule;
    }

    if (availabilityDto.isAcceptingNewPatients !== undefined) {
      vet.acceptsNewPatients = availabilityDto.isAcceptingNewPatients;
    }

    if (availabilityDto.isEmergencyAvailable !== undefined) {
      vet.acceptsEmergencies = availabilityDto.isEmergencyAvailable;
    }

    return await this.vetRepository.save(vet);
  }

  /**
   * Get veterinarian availability
   */
  async getAvailability(id: string): Promise<{
    workingHours: any;
    acceptsNewPatients: boolean;
    acceptsEmergencies: boolean;
    appointmentDuration: number;
    advanceBookingDays: number;
    cancellationHours: number;
  }> {
    const vet = await this.findOne(id);
    
    return {
      workingHours: vet.workingHours,
      acceptsNewPatients: vet.acceptsNewPatients,
      acceptsEmergencies: vet.acceptsEmergencies,
      appointmentDuration: vet.appointmentDuration,
      advanceBookingDays: vet.advanceBookingDays,
      cancellationHours: vet.cancellationHours,
    };
  }

  /**
   * Find veterinarians by specialty
   */
  async findBySpecialty(specialty: string): Promise<Veterinarian[]> {
    return await this.vetRepository
      .createQueryBuilder('vet')
      .leftJoinAndSelect('vet.user', 'user')
      .where('vet.status = :status', { status: VetStatus.ACTIVE })
      .andWhere('vet.isVerified = :isVerified', { isVerified: true })
      .andWhere('vet.specialties LIKE :specialty', { specialty: `%"${specialty}"%` })
      .orderBy('vet.averageRating', 'DESC')
      .getMany();
  }

  /**
   * Get veterinarians pending verification
   */
  async findPendingVerification(): Promise<Veterinarian[]> {
    return await this.vetRepository.find({
      where: {
        status: VetStatus.PENDING_VERIFICATION,
        isVerified: false,
      },
      relations: ['user'],
      order: {
        createdAt: 'ASC',
      },
    });
  }

  /**
   * Update veterinarian rating
   */
  async updateRating(id: string, newRating: number): Promise<Veterinarian> {
    const vet = await this.findOne(id);
    
    const totalRating = vet.averageRating * vet.totalReviews + newRating;
    vet.totalReviews += 1;
    vet.averageRating = Number((totalRating / vet.totalReviews).toFixed(2));
    
    return await this.vetRepository.save(vet);
  }

  /**
   * Increment appointment count
   */
  async incrementAppointmentCount(id: string): Promise<Veterinarian> {
    const vet = await this.findOne(id);
    vet.totalAppointments += 1;
    return await this.vetRepository.save(vet);
  }

  /**
   * Get veterinarian statistics
   */
  async getStatistics(): Promise<{
    total: number;
    active: number;
    pending: number;
    suspended: number;
    verified: number;
  }> {
    const [total, active, pending, suspended, verified] = await Promise.all([
      this.vetRepository.count(),
      this.vetRepository.count({ where: { status: VetStatus.ACTIVE } }),
      this.vetRepository.count({ where: { status: VetStatus.PENDING_VERIFICATION } }),
      this.vetRepository.count({ where: { status: VetStatus.SUSPENDED } }),
      this.vetRepository.count({ where: { isVerified: true } }),
    ]);

    return {
      total,
      active,
      pending,
      suspended,
      verified,
    };
  }
}
