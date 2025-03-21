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

  private async startMonitoring() {
    setInterval(async () => {
      const patients = await this.patientsRepository.find();
  
      for (const patient of patients) {
        if (!patient.id) continue; // ✅ ข้ามถ้าไม่มี ID
  
        const updatedPatient = {
          ...patient,
          oxygen: this.getRandomValue(patient.oxygen, 80, 100),
          heartRate: this.getRandomValue(patient.heartRate, 60, 120),
          updated_date: new Date(),
        };
  
        try {
          await this.patientsRepository.save(updatedPatient);
        } catch (error) {
          console.error(`❌ Failed to update patient ID ${patient.id}:`, error);
        }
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
    const patient = await this.patientsRepository.findOneBy({ id: patientId });

    if (!patient) {
      throw new NotFoundException(`❌ Patient with id ${patientId} not found`);
    }

    // 🔹 ลบรูปเก่า (ถ้ามี)
    if (patient.image) {
      await this.deleteOldImage(patient.image);
    }

    // 🔹 อัปเดตรูปใหม่ในฐานข้อมูล
    await this.patientsRepository.update(patientId, { image: imagePath });

    const updatedPatient = await this.patientsRepository.findOneBy({
      id: patientId,
    });

    return updatedPatient;
  }

  async deleteOldImage(oldImagePath: string) {
    if (!oldImagePath) return;

    const imagePath = path.join(
      __dirname,
      '../../uploads',
      path.basename(oldImagePath),
    );

    fs.access(imagePath, fs.constants.F_OK, (err) => {
      if (!err) {
        fs.unlink(imagePath, (err) => {
          if (err) console.error('❌ Error deleting old image:', err);
        });
      }
    });
  }
}
