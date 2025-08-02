import { Injectable, NotFoundException, ForbiddenException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Pet } from '../entities/pet.entity';

@Injectable()
export class PetsService {
  constructor(
    @InjectRepository(Pet)
    private petRepository: Repository<Pet>,
  ) {}

  async create(petData: Partial<Pet>, ownerId: string): Promise<Pet> {
    const pet = this.petRepository.create({
      ...petData,
      ownerId,
    });
    return this.petRepository.save(pet);
  }

  async findAllByOwner(ownerId: string): Promise<Pet[]> {
    return this.petRepository.find({
      where: { ownerId },
      relations: ['appointments', 'medicalRecords'],
    });
  }

  async findOne(id: string, ownerId: string): Promise<Pet> {
    const pet = await this.petRepository.findOne({
      where: { id },
      relations: ['owner', 'appointments', 'medicalRecords'],
    });

    if (!pet) {
      throw new NotFoundException('Pet not found');
    }

    // Check if the user owns this pet
    if (pet.ownerId !== ownerId) {
      throw new ForbiddenException('You can only access your own pets');
    }

    return pet;
  }

  async update(id: string, updateData: Partial<Pet>, ownerId: string): Promise<Pet> {
    const pet = await this.findOne(id, ownerId);
    Object.assign(pet, updateData);
    return this.petRepository.save(pet);
  }

  async remove(id: string, ownerId: string): Promise<void> {
    const pet = await this.findOne(id, ownerId);
    await this.petRepository.remove(pet);
  }
}
