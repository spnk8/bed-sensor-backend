import {  
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
  UploadedFile,
  UseInterceptors,
  BadRequestException,  // Import to throw custom error
} from '@nestjs/common';
import { PatientService } from './patient.service';
import { CreatePatientDto } from './dto/create-patient.dto';
import { UpdatePatientDto } from './dto/update-patient.dto';
import { FileInterceptor } from '@nestjs/platform-express';
import { diskStorage } from 'multer';
import { extname } from 'path';

@Controller('patient')
export class PatientController {
  constructor(private readonly patientService: PatientService) {}

  @Get()
  findAll() {
    return this.patientService.getAllPatient();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.patientService.getPatientByID(+id);
  }

  @Post()
  create(@Body() createPatientDto: CreatePatientDto) {
    return this.patientService.create(createPatientDto);
  }

  @Patch(':id')
  update(@Param('id') id: string, @Body() updatePatientDto: UpdatePatientDto) {
    return this.patientService.updatePatient(+id, updatePatientDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.patientService.deletePatient(+id);
  }

  @Post('upload')
  @UseInterceptors(
    FileInterceptor('image', {
      storage: diskStorage({
        destination: './uploads',
        filename: (req, file, callback) => {
          const uniqueSuffix = Date.now() + '-' + Math.round(Math.random() * 1E9);
          callback(null, file.fieldname + '-' + uniqueSuffix + extname(file.originalname));
        },
      }),
    }),
  )
  uploadFile(@UploadedFile() file: Express.Multer.File) {
    console.log('Received file:', file); // ตรวจสอบข้อมูลไฟล์ที่ได้รับ

    // ตรวจสอบว่าไฟล์มีการอัปโหลดเข้ามาหรือไม่
    if (!file) {
      throw new BadRequestException('No file uploaded');
    }

    try {
      return {
        message: 'File uploaded successfully',
        filePath: `/uploads/${file.filename}`,
      };
    } catch (error) {
      console.error('Error uploading file:', error);
      throw new Error('Internal Server Error');
    }
  }
}
