import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
  Query,
  UseGuards,
  Request,
  HttpStatus,
  ParseUUIDPipe,
} from '@nestjs/common';
import {
  ApiTags,
  ApiOperation,
  ApiResponse,
  ApiBearerAuth,
  ApiQuery,
} from '@nestjs/swagger';
import { JwtAuthGuard } from '../../auth/guards/jwt-auth.guard';
import { VetsService } from '../services/vets.service';
import { CreateVetDto, UpdateVetDto, VetSearchDto, VetAvailabilityDto } from '../dto/vet.dto';
import { Veterinarian } from '../entities/veterinarian.entity';

@ApiTags('vets')
@Controller('vets')
export class VetsController {
  constructor(private readonly vetsService: VetsService) {}

  @Get()
  @ApiOperation({ summary: 'Get all veterinarians with optional filtering' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Veterinarians retrieved successfully' })
  @ApiQuery({ name: 'page', required: false, type: Number, description: 'Page number' })
  @ApiQuery({ name: 'limit', required: false, type: Number, description: 'Items per page' })
  @ApiQuery({ name: 'search', required: false, type: String, description: 'Search term' })
  @ApiQuery({ name: 'specialties', required: false, type: [String], description: 'Filter by specialties' })
  @ApiQuery({ name: 'city', required: false, type: String, description: 'Filter by city' })
  @ApiQuery({ name: 'state', required: false, type: String, description: 'Filter by state' })
  @ApiQuery({ name: 'zipCode', required: false, type: String, description: 'Filter by ZIP code' })
  @ApiQuery({ name: 'clinicType', required: false, type: String, description: 'Filter by clinic type' })
  @ApiQuery({ name: 'minRating', required: false, type: Number, description: 'Minimum rating' })
  @ApiQuery({ name: 'maxDistance', required: false, type: Number, description: 'Maximum distance in miles' })
  @ApiQuery({ name: 'latitude', required: false, type: Number, description: 'User latitude' })
  @ApiQuery({ name: 'longitude', required: false, type: Number, description: 'User longitude' })
  @ApiQuery({ name: 'isAcceptingNewPatients', required: false, type: Boolean, description: 'Accepting new patients' })
  @ApiQuery({ name: 'isEmergencyAvailable', required: false, type: Boolean, description: 'Emergency services available' })
  async findAll(@Query() searchDto: VetSearchDto) {
    const result = await this.vetsService.findAll(searchDto);
    return {
      success: true,
      data: result.vets,
      meta: {
        total: result.total,
        page: result.page,
        limit: result.limit,
        totalPages: result.totalPages,
      },
    };
  }

  @Get('statistics')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Get veterinarian statistics (admin only)' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Statistics retrieved successfully' })
  async getStatistics() {
    const stats = await this.vetsService.getStatistics();
    return { success: true, data: stats };
  }

  @Get('pending-verification')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Get veterinarians pending verification (admin only)' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Pending veterinarians retrieved successfully' })
  async findPendingVerification() {
    const vets = await this.vetsService.findPendingVerification();
    return { success: true, data: vets };
  }

  @Get('specialty/:specialty')
  @ApiOperation({ summary: 'Get veterinarians by specialty' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Veterinarians retrieved successfully' })
  async findBySpecialty(@Param('specialty') specialty: string) {
    const vets = await this.vetsService.findBySpecialty(specialty);
    return { success: true, data: vets };
  }

  @Get('profile')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Get current user veterinarian profile' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Profile retrieved successfully' })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Profile not found' })
  async getProfile(@Request() req) {
    const vet = await this.vetsService.findByUserId(req.user.sub);
    return { success: true, data: vet };
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get veterinarian by ID' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Veterinarian retrieved successfully' })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Veterinarian not found' })
  async findOne(@Param('id', ParseUUIDPipe) id: string) {
    const vet = await this.vetsService.findOne(id);
    return { success: true, data: vet };
  }

  @Get(':id/availability')
  @ApiOperation({ summary: 'Get veterinarian availability' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Availability retrieved successfully' })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Veterinarian not found' })
  async getAvailability(@Param('id', ParseUUIDPipe) id: string) {
    const availability = await this.vetsService.getAvailability(id);
    return { success: true, data: availability };
  }

  @Post()
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Create veterinarian profile' })
  @ApiResponse({ status: HttpStatus.CREATED, description: 'Profile created successfully', type: Veterinarian })
  @ApiResponse({ status: HttpStatus.CONFLICT, description: 'Profile already exists or license number taken' })
  async create(@Body() createVetDto: CreateVetDto, @Request() req) {
    const vet = await this.vetsService.create(createVetDto, req.user.sub);
    return { success: true, data: vet, message: 'Veterinarian profile created successfully' };
  }

  @Patch(':id')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Update veterinarian profile' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Profile updated successfully', type: Veterinarian })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Veterinarian not found' })
  @ApiResponse({ status: HttpStatus.CONFLICT, description: 'License number already taken' })
  async update(
    @Param('id', ParseUUIDPipe) id: string,
    @Body() updateVetDto: UpdateVetDto,
  ) {
    const vet = await this.vetsService.update(id, updateVetDto);
    return { success: true, data: vet, message: 'Profile updated successfully' };
  }

  @Patch(':id/availability')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Update veterinarian availability' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Availability updated successfully' })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Veterinarian not found' })
  async updateAvailability(
    @Param('id', ParseUUIDPipe) id: string,
    @Body() availabilityDto: VetAvailabilityDto,
  ) {
    const vet = await this.vetsService.updateAvailability(id, availabilityDto);
    return { success: true, data: vet, message: 'Availability updated successfully' };
  }

  @Patch(':id/verify')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Verify veterinarian (admin only)' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Veterinarian verified successfully' })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Veterinarian not found' })
  async verify(@Param('id', ParseUUIDPipe) id: string, @Request() req) {
    const vet = await this.vetsService.verify(id, req.user.sub);
    return { success: true, data: vet, message: 'Veterinarian verified successfully' };
  }

  @Patch(':id/suspend')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Suspend veterinarian (admin only)' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Veterinarian suspended successfully' })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Veterinarian not found' })
  async suspend(@Param('id', ParseUUIDPipe) id: string) {
    const vet = await this.vetsService.suspend(id);
    return { success: true, data: vet, message: 'Veterinarian suspended successfully' };
  }

  @Patch(':id/reactivate')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Reactivate veterinarian (admin only)' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Veterinarian reactivated successfully' })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Veterinarian not found' })
  async reactivate(@Param('id', ParseUUIDPipe) id: string) {
    const vet = await this.vetsService.reactivate(id);
    return { success: true, data: vet, message: 'Veterinarian reactivated successfully' };
  }

  @Patch(':id/rating')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Update veterinarian rating (internal use)' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Rating updated successfully' })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Veterinarian not found' })
  async updateRating(
    @Param('id', ParseUUIDPipe) id: string,
    @Body('rating') rating: number,
  ) {
    const vet = await this.vetsService.updateRating(id, rating);
    return { success: true, data: vet, message: 'Rating updated successfully' };
  }

  @Delete(':id')
  @UseGuards(JwtAuthGuard)
  @ApiBearerAuth()
  @ApiOperation({ summary: 'Delete veterinarian profile' })
  @ApiResponse({ status: HttpStatus.OK, description: 'Profile deleted successfully' })
  @ApiResponse({ status: HttpStatus.NOT_FOUND, description: 'Veterinarian not found' })
  async remove(@Param('id', ParseUUIDPipe) id: string) {
    await this.vetsService.remove(id);
    return { success: true, message: 'Veterinarian profile deleted successfully' };
  }
}
