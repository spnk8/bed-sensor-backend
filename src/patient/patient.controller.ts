import {
  Controller,
  Get,
  Post,
  Patch,
  Delete,
  Param,
  Body,
  UploadedFile,
  UseInterceptors,
} from '@nestjs/common';
import { PatientService } from './patient.service';
import { CreatePatientDto } from './dto/create-patient.dto';
import { UpdatePatientDto } from './dto/update-patient.dto';
import { FileInterceptor } from '@nestjs/platform-express';
import { diskStorage } from 'multer';
import { extname } from 'path';
import * as fs from 'fs';

@Controller('patient')
export class PatientController {
  constructor(private readonly patientService: PatientService) {}

  @Get()
  async findAll() {
    return await this.patientService.getAllPatient();
  }

  @Get(':id')
  async findOne(@Param('id') id: number) {
    return await this.patientService.getPatientByID(id);
  }

  @Post()
  async create(@Body() createPatientDto: CreatePatientDto) {
    return await this.patientService.create(createPatientDto);
  }

  @Patch(':id')
  async update(
    @Param('id') id: number,
    @Body() updatePatientDto: UpdatePatientDto,
  ) {
    return await this.patientService.updatePatient(id, updatePatientDto);
  }

  @Delete(':id')
  async remove(@Param('id') id: number) {
    return await this.patientService.deletePatient(id);
  }

  @Post('upload')
  @UseInterceptors(
    FileInterceptor('image', {
      storage: diskStorage({
        destination: './uploads/temp', // 🔹 เก็บใน temp ก่อน
        filename: (req, file, callback) => {
          const uniqueSuffix =
            Date.now() + '-' + Math.round(Math.random() * 1e9);
          callback(null, uniqueSuffix + extname(file.originalname));
        },
      }),
    }),
  )
  async uploadFile(
    @UploadedFile() file: Express.Multer.File,
    @Body('patientId') patientId?: number,
  ) {
    console.log('📌 Received patientId:', patientId);
    console.log('📌 Uploaded file:', file.filename);

    if (!file) {
      throw new Error('❌ No file uploaded');
    }

    const tempFilePath = `/uploads/temp/${file.filename}`;

    if (patientId) {
      // ✅ ถ้ามี patientId ให้ย้ายไฟล์ไปโฟลเดอร์หลัก
      const finalFilePath = `/uploads/${file.filename}`;
      fs.renameSync(
        `./uploads/temp/${file.filename}`,
        `./uploads/${file.filename}`,
      );

      const updatedPatient = await this.patientService.updatePatientImage(
        patientId,
        finalFilePath,
      );
      console.log('✅ Updated patient image:', updatedPatient);
      return { imageUrl: finalFilePath };
    }

    return { imageUrl: tempFilePath }; // ✅ คืนค่า temp path กลับไป
  }
}
