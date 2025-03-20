import { Injectable, NotFoundException } from '@nestjs/common';
import { CreatePatientDto } from './dto/create-patient.dto';
import { UpdatePatientDto } from './dto/update-patient.dto';
import { Patient } from './entities/patient.entity';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { ConfigService } from '@nestjs/config';
import * as fs from 'fs';
import * as path from 'path';

@Injectable()
export class PatientService {
  constructor(
    @InjectRepository(Patient)
    private patientsRepository: Repository<Patient>,
    private readonly configService: ConfigService,
  ) {
    this.startMonitoring();
  }

  private startMonitoring() {
    setInterval(async () => {
      const patients = await this.patientsRepository.find();

      for (const patient of patients) {
        const updatedPatient = {
          ...patient,
          oxygen: this.getRandomValue(patient.oxygen, 80, 100),
          heartRate: this.getRandomValue(patient.heartRate, 60, 120),
          updated_date: new Date(),
        };

        await this.patientsRepository.update(patient.id, updatedPatient);
      }
    }, 1000);
  }

  private getRandomValue(current: number, min: number, max: number): number {
    const change = Math.floor(Math.random() * 5) - 2;
    const newValue = current + change;
    return Math.min(max, Math.max(min, newValue));
  }

  create(createPatientDto: CreatePatientDto): Promise<Patient> {
    return this.patientsRepository.save(createPatientDto);
  }

  getAllPatient(): Promise<Patient[]> {
    return this.patientsRepository.find();
  }

  async getPatientByID(id: number): Promise<Patient | null> {
    const patient = await this.patientsRepository.findOneBy({ id: id });

    if (!patient) {
      throw new Error(`User with id ${id} not found`);
    }

    if (patient.image) {
      const baseUrl =
        this.configService.get<string>('BASE_URL') ?? 'http://localhost:3000';
      patient.image = `${baseUrl}${patient.image}`;
    }

    return patient;
  }

  updatePatient(id: number, updatePatientDto: UpdatePatientDto) {
    return this.patientsRepository.update(id, updatePatientDto);
  }

  async deletePatient(id: number): Promise<void> {
    const patient = await this.patientsRepository.findOneBy({ id });

    if (!patient) {
      throw new NotFoundException(`Patient with id ${id} not found`);
    }

    // ✅ ตรวจสอบว่ามีรูปไหม และลบออกจากเซิร์ฟเวอร์
    if (patient.image) {
      const imagePath = path.join(
        __dirname,
        '../../uploads',
        patient.image.replace('/uploads/', ''),
      );
      if (fs.existsSync(imagePath)) {
        fs.unlinkSync(imagePath);
      }
    }

    await this.patientsRepository.remove(patient);
  }

  async updatePatientImage(patientId: number, imagePath: string) {
    console.log('📌 กำลังอัปเดตรูปให้กับ Patient ID:', patientId);
    console.log('📌 เส้นทางรูปภาพใหม่:', imagePath);

    const patient = await this.patientsRepository.findOneBy({ id: patientId });

    if (!patient) {
      throw new NotFoundException(`❌ Patient with id ${patientId} not found`);
    }

    console.log('✅ พบผู้ป่วย:', patient);

    await this.patientsRepository.update(patientId, { image: imagePath });

    const updatedPatient = await this.patientsRepository.findOneBy({
      id: patientId,
    });

    console.log('✅ อัปเดตรูปภาพสำเร็จ:', updatedPatient);

    return updatedPatient;
  }

  async deleteTempImages() {
    const tempDir = path.join(__dirname, '../../uploads/temp');
    fs.readdir(tempDir, (err, files) => {
      if (err) {
        console.error('❌ Error reading temp folder:', err);
        return;
      }
      for (const file of files) {
        fs.unlink(path.join(tempDir, file), (err) => {
          if (err) console.error('❌ Error deleting temp file:', err);
        });
      }
      console.log('🗑️ ลบไฟล์ temp สำเร็จ');
    });
  }
}
