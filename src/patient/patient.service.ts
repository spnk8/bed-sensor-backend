import { Injectable, NotFoundException } from '@nestjs/common';
import { CreatePatientDto } from './dto/create-patient.dto';
import { UpdatePatientDto } from './dto/update-patient.dto';
import { Patient } from './entities/patient.entity';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { ConfigService } from '@nestjs/config';

@Injectable()
export class PatientService {
  constructor(
    @InjectRepository(Patient)
    private patientsRepository: Repository<Patient>,
    private readonly configService: ConfigService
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
      const baseUrl = this.configService.get<string>('BASE_URL') ?? 'http://localhost:3000';
      patient.image = `${baseUrl}${patient.image}`;
    }
  
    return patient;
  }

  updatePatient(id: number, updatePatientDto: UpdatePatientDto) {
    return this.patientsRepository.update(id, updatePatientDto);
  }

  async deletePatient(id: number) {
    const patient = await this.patientsRepository.findOneBy({ id: id });
    if (!patient) {
      throw new NotFoundException(`Patient with id ${id} not found`);
    }
    return this.patientsRepository.remove(patient);
  }

// patient.service.ts
async updatePatientImage(patientId: number, imagePath: string) {
  const patient = await this.patientsRepository.findOneBy({ id: patientId });

  if (!patient) {
    throw new NotFoundException(`Patient with id ${patientId} not found`);
  }

  // ตรวจสอบการอัปเดต image
  console.log('Updating patient image:', imagePath);  // ตรวจสอบว่ามีการส่ง path ของไฟล์หรือไม่
  
  await this.patientsRepository.update(patientId, { image: imagePath });

  // ลองดึงข้อมูลที่อัปเดตแล้ว
  const updatedPatient = await this.patientsRepository.findOneBy({ id: patientId });
  console.log('Updated patient:', updatedPatient);  // ตรวจสอบข้อมูลที่อัปเดต

  return updatedPatient;
}

  
}
