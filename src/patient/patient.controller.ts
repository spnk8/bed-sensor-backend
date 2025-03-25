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
import { 
  ApiTags, 
  ApiOperation, 
  ApiResponse, 
  ApiParam, 
  ApiBearerAuth, 
  ApiConsumes, 
  ApiBody 
} from '@nestjs/swagger';

@ApiTags('patient') // 🔹 หมวดหมู่ Patient ใน Swagger
@ApiBearerAuth() // 🔹 ต้องใช้ Authentication
@Controller('patient')
export class PatientController {
  constructor(private readonly patientService: PatientService) {}

  @Get()
  @ApiOperation({ summary: 'Get all patients' })
  @ApiResponse({ status: 200, description: 'List of all patients' })
  async findAll() {
    return await this.patientService.getAllPatient();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get patient by ID' })
  @ApiParam({ name: 'id', type: Number, description: 'Patient ID' })
  @ApiResponse({ status: 200, description: 'Patient data retrieved' })
  async findOne(@Param('id') id: number) {
    return await this.patientService.getPatientByID(id);
  }

  @Post()
  @ApiOperation({ summary: 'Create a new patient' })
  @ApiResponse({ status: 201, description: 'Patient created successfully' })
  async create(@Body() createPatientDto: CreatePatientDto) {
    return await this.patientService.create(createPatientDto);
  }

  @Patch(':id')
  @ApiOperation({ summary: 'Update patient details' })
  @ApiParam({ name: 'id', type: Number, description: 'Patient ID' })
  @ApiResponse({ status: 200, description: 'Patient updated successfully' })
  async update(
    @Param('id') id: number,
    @Body() updatePatientDto: UpdatePatientDto,
  ) {
    return await this.patientService.updatePatient(id, updatePatientDto);
  }

  @Delete(':id')
  @ApiOperation({ summary: 'Delete patient' })
  @ApiParam({ name: 'id', type: Number, description: 'Patient ID' })
  @ApiResponse({ status: 200, description: 'Patient deleted successfully' })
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
  @ApiOperation({ summary: 'Upload patient image' })
  @ApiConsumes('multipart/form-data')
  @ApiBody({
    schema: {
      type: 'object',
      properties: {
        patientId: { type: 'number', example: 1 },
        image: { type: 'string', format: 'binary' },
      },
    },
  })
  @ApiResponse({ status: 201, description: 'File uploaded successfully' })
  async uploadFile(
    @UploadedFile() file: Express.Multer.File,
    @Body('patientId') patientId?: number,
  ) {
    if (!file) {
      throw new Error('❌ No file uploaded');
    }

    const tempFilePath = `/uploads/temp/${file.filename}`;

    if (patientId) {
      const finalFilePath = `/uploads/${file.filename}`;
      fs.renameSync(
        `./uploads/temp/${file.filename}`,
        `./uploads/${file.filename}`,
      );

      await this.patientService.updatePatientImage(patientId, finalFilePath);
      return { imageUrl: finalFilePath };
    }

    return { imageUrl: tempFilePath };
  }
}
