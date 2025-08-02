import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';

import { Veterinarian } from './entities/veterinarian.entity';
import { VetsService } from './services/vets.service';
import { VetsController } from './controllers/vets.controller';

@Module({
  imports: [TypeOrmModule.forFeature([Veterinarian])],
  controllers: [VetsController],
  providers: [VetsService],
  exports: [VetsService],
})
export class VetsModule {}
