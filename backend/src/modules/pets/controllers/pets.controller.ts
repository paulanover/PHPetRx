import {
  Controller,
  Get,
  Post,
  Put,
  Delete,
  Body,
  Param,
  UseGuards,
  Request,
} from '@nestjs/common';
import { ApiTags, ApiOperation, ApiResponse, ApiBearerAuth } from '@nestjs/swagger';

import { PetsService } from '../services/pets.service';
import { JwtAuthGuard } from '../../auth/guards/jwt-auth.guard';

@ApiTags('pets')
@Controller('pets')
@UseGuards(JwtAuthGuard)
@ApiBearerAuth('access-token')
export class PetsController {
  constructor(private readonly petsService: PetsService) {}

  @Post()
  @ApiOperation({ summary: 'Add a new pet' })
  @ApiResponse({ status: 201, description: 'Pet created successfully' })
  async create(@Request() req, @Body() createPetDto: any) {
    const pet = await this.petsService.create(createPetDto, req.user.id);
    return {
      success: true,
      message: 'Pet added successfully',
      data: pet,
    };
  }

  @Get()
  @ApiOperation({ summary: 'Get all pets for current user' })
  @ApiResponse({ status: 200, description: 'Pets retrieved successfully' })
  async findAll(@Request() req) {
    const pets = await this.petsService.findAllByOwner(req.user.id);
    return {
      success: true,
      data: pets,
    };
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get pet by ID' })
  @ApiResponse({ status: 200, description: 'Pet retrieved successfully' })
  @ApiResponse({ status: 404, description: 'Pet not found' })
  async findOne(@Param('id') id: string, @Request() req) {
    const pet = await this.petsService.findOne(id, req.user.id);
    return {
      success: true,
      data: pet,
    };
  }

  @Put(':id')
  @ApiOperation({ summary: 'Update pet information' })
  @ApiResponse({ status: 200, description: 'Pet updated successfully' })
  async update(@Param('id') id: string, @Body() updatePetDto: any, @Request() req) {
    const pet = await this.petsService.update(id, updatePetDto, req.user.id);
    return {
      success: true,
      message: 'Pet updated successfully',
      data: pet,
    };
  }

  @Delete(':id')
  @ApiOperation({ summary: 'Delete pet' })
  @ApiResponse({ status: 200, description: 'Pet deleted successfully' })
  async remove(@Param('id') id: string, @Request() req) {
    await this.petsService.remove(id, req.user.id);
    return {
      success: true,
      message: 'Pet deleted successfully',
    };
  }
}
