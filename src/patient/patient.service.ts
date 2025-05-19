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

  private evaluateStatus(
    oxygen: number,
    heartRate: number,
    position: number,
  ): number {
    const settings = {
      heartRate: { minValue: 60, maxValue: 100 },
      oxygen: { minValue: 90 },
      position: { allowedValues: [2, 3, 4, 5] },
    };

    const oxygenLow = oxygen < settings.oxygen.minValue;
    const heartRateAbnormal =
      heartRate < settings.heartRate.minValue ||
      heartRate > settings.heartRate.maxValue;
    const positionInvalid = !settings.position.allowedValues.includes(position);

    return oxygenLow || heartRateAbnormal || positionInvalid ? 1 : 0;
  }

  private async startMonitoring() {
    setInterval(async () => {
      const patients = await this.patientsRepository.find();

      for (const patient of patients) {
        if (!patient.patient_id) continue;
        if (!patient.patient_id) continue;

        const newOxygen = this.getRandomValue(patient.oxygen, 80, 100);
        const newHeartRate = this.getRandomValue(patient.heartRate, 60, 120);
        const newStatus = this.evaluateStatus(
          newOxygen,
          newHeartRate,
          patient.position,
        );

        const updatedPatient = {
          ...patient,
          oxygen: newOxygen,
          heartRate: newHeartRate,
          status: newStatus, // ✅ ใส่ status ที่ประเมินแล้ว
          updated_date: new Date(),
        };

        try {
          await this.patientsRepository.save(updatedPatient);
        } catch (error) {
          console.error(
            `❌ Failed to update patient ID ${patient.patient_id}:`,
            error,
          );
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

  async getPatientByID(patient_id: number): Promise<Patient | null> {
    const patient = await this.patientsRepository.findOneBy({
      patient_id: patient_id,
    });

    if (!patient) {
      throw new Error(`User with id ${patient_id} not found`);
      throw new Error(`User with id ${patient_id} not found`);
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

  async deletePatient(patient_id: number): Promise<void> {
    const patient = await this.patientsRepository.findOneBy({ patient_id });
  async deletePatient(patient_id: number): Promise<void> {
    const patient = await this.patientsRepository.findOneBy({ patient_id });

    if (!patient) {
      throw new NotFoundException(`Patient with id ${patient_id} not found`);
      throw new NotFoundException(`Patient with id ${patient_id} not found`);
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

  async updatePatientImage(patient_id: number, imagePath: string) {
    const patient = await this.patientsRepository.findOneBy({
      patient_id: patient_id,
    });

    if (!patient) {
      throw new NotFoundException(`❌ Patient with id ${patient_id} not found`);
      throw new NotFoundException(`❌ Patient with id ${patient_id} not found`);
    }

    // 🔹 ลบรูปเก่า (ถ้ามี)
    if (patient.image) {
      await this.deleteOldImage(patient.image);
    }

    // 🔹 อัปเดตรูปใหม่ในฐานข้อมูล
    await this.patientsRepository.update(patient_id, { image: imagePath });
    await this.patientsRepository.update(patient_id, { image: imagePath });

    const updatedPatient = await this.patientsRepository.findOneBy({
      patient_id: patient_id,
      patient_id: patient_id,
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
