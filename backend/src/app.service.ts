import { Injectable } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';

@Injectable()
export class AppService {
  constructor(private configService: ConfigService) {}

  getApiInfo() {
    return {
      name: this.configService.get('APP_NAME', 'PetPal Connect API'),
      version: this.configService.get('API_VERSION', 'v1'),
      description: 'PetPal Connect API - Connecting pet owners with trusted veterinarians',
      status: 'active',
      timestamp: new Date().toISOString(),
      environment: this.configService.get('NODE_ENV', 'development'),
      documentation: '/api/docs',
    };
  }

  getHealth() {
    return {
      status: 'healthy',
      timestamp: new Date().toISOString(),
      uptime: process.uptime(),
      environment: this.configService.get('NODE_ENV', 'development'),
      memory: {
        used: Math.round(process.memoryUsage().heapUsed / 1024 / 1024 * 100) / 100,
        total: Math.round(process.memoryUsage().heapTotal / 1024 / 1024 * 100) / 100,
      },
      version: {
        node: process.version,
        api: this.configService.get('API_VERSION', 'v1'),
      },
    };
  }
}
