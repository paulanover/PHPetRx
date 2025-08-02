import { Injectable } from '@nestjs/common';

@Injectable()
export class FileUploadService {
  async uploadFile() {
    return { message: 'File upload service - to be implemented' };
  }
}
