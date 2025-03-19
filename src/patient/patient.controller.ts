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
  BadRequestException,
  InternalServerErrorException,  // Import for internal server error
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
  async uploadFile(@UploadedFile() file: Express.Multer.File) {
    if (!file) {
      throw new BadRequestException('No file uploaded');
    }
  
    const filePath = `/uploads/${file.filename}`;
    console.log(`📌 ไฟล์ถูกอัปโหลดแล้ว: ${filePath}`);
  
    try {
      // สมมติว่า patientId ของผู้ป่วยคือ 12 (หรือจากตัวแปรที่เหมาะสม)
      const patientId = 12; // คุณต้องใช้ patientId จริงที่คุณต้องการอัปเดต
      const updatedPatient = await this.patientService.updatePatientImage(patientId, filePath);
  
      return {
        message: 'File uploaded and patient image updated successfully',
        updatedPatient,  // ส่งข้อมูลผู้ป่วยที่ได้รับการอัปเดต
      };
    } catch (error) {
      console.error('❌ Error updating patient image:', error);
      throw new Error('Internal Server Error');
    }
  }
  
}
