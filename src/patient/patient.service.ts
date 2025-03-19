import { Injectable, NotFoundException } from '@nestjs/common';
import { CreatePatientDto } from './dto/create-patient.dto';
import { UpdatePatientDto } from './dto/update-patient.dto';
import { Patient } from './entities/patient.entity';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';

@Injectable()
export class PatientService {
  // private patients: Patient[] = [
  //   {
  //     id: 1,
  //     bedID: 101,
  //     roomID: 1,
  //     departmentID: 1,
  //     name: 'Lucine Ellard',
  //     birthDate: new Date('1996-12-05'),
  //     admitDate: new Date('2025-02-24'),
  //     status: '1',
  //     telFam: '081-234-5678',
  //     image: 'https://example.com/patient1.jpg',
  //     condition: '3',
  //     sex: 'F',
  //     remark: null,
  //     oxygen: 95,
  //     heartRate: 72,
  //     created_date: new Date('2025-02-19'),
  //     updated_date: new Date('2025-02-19'),
  //   },
  //   {
  //     id: 2,
  //     bedID: 102,
  //     roomID: 1,
  //     departmentID: 1,
  //     name: 'John Doe',
  //     birthDate: new Date('1985-07-22'),
  //     admitDate: new Date('2025-02-23'),
  //     status: '0',
  //     telFam: '081-567-1234',
  //     image: 'https://example.com/patient2.jpg',
  //     condition: '2',
  //     sex: 'M',
  //     remark: '',
  //     oxygen: 88,
  //     heartRate: 80,
  //     created_date: new Date('2025-02-18'),
  //     updated_date: new Date('2025-02-20'),
  //   },
  //   {
  //     id: 3,
  //     bedID: 103,
  //     roomID: 2,
  //     departmentID: 2,
  //     name: 'Alice Smith',
  //     birthDate: new Date('1972-09-14'),
  //     admitDate: new Date('2025-02-21'),
  //     status: '1',
  //     telFam: '089-456-7890',
  //     image: 'https://example.com/patient3.jpg',
  //     condition: '4',
  //     sex: 'F',
  //     remark: 'Diabetic',
  //     oxygen: 92,
  //     heartRate: 76,
  //     created_date: new Date('2025-02-17'),
  //     updated_date: new Date('2025-02-21'),
  //   },
  //   {
  //     id: 4,
  //     bedID: 104,
  //     roomID: 2,
  //     departmentID: 3,
  //     name: 'Michael Brown',
  //     birthDate: new Date('1990-03-08'),
  //     admitDate: new Date('2025-02-20'),
  //     status: '1',
  //     telFam: '083-333-4444',
  //     image: 'https://example.com/patient4.jpg',
  //     condition: '1',
  //     sex: 'M',
  //     remark: '',
  //     oxygen: 98,
  //     heartRate: 70,
  //     created_date: new Date('2025-02-16'),
  //     updated_date: new Date('2025-02-22'),
  //   },
  //   {
  //     id: 5,
  //     bedID: 105,
  //     roomID: 3,
  //     departmentID: 1,
  //     name: 'Sophia Johnson',
  //     birthDate: new Date('2002-05-11'),
  //     admitDate: new Date('2025-02-25'),
  //     status: '0',
  //     telFam: '082-222-5555',
  //     image: 'https://example.com/patient5.jpg',
  //     condition: '5',
  //     sex: 'F',
  //     remark: 'Severe asthma',
  //     oxygen: 85,
  //     heartRate: 110,
  //     created_date: new Date('2025-02-15'),
  //     updated_date: new Date('2025-02-25'),
  //   },
  // ];
  constructor(
    @InjectRepository(Patient)
    private patientsRepository: Repository<Patient>,
  ) {
    this.startMonitoring();
  }

  private startMonitoring() {
    setInterval(async () => {
      const patients = await this.patientsRepository.find(); // ดึงข้อมูลจากฐานข้อมูล

      for (const patient of patients) {
        const updatedPatient = {
          ...patient,
          oxygen: this.getRandomValue(patient.oxygen, 80, 100), // ค่าจะอยู่ระหว่าง 80 - 100
          heartRate: this.getRandomValue(patient.heartRate, 60, 120), // ค่าจะอยู่ระหว่าง 60 - 120
          updated_date: new Date(), // อัปเดตเวลา
        };

        await this.patientsRepository.update(patient.id, updatedPatient); // อัปเดตฐานข้อมูล
      }
    }, 1000); // อัปเดตทุก 1 วินาที
  }
  /**
   * ฟังก์ชันนี้ใช้ setInterval เพื่ออัปเดตค่า Oxygen และ Heart Rate ทุกๆ 1 วินาที
   */
  // private startMonitoring() {
  //   setInterval(() => {
  //     this.patients = this.patients.map((patient) => ({
  //       ...patient,
  //       oxygen: this.getRandomValue(patient.oxygen, 80, 100), // ค่าจะอยู่ระหว่าง 80 - 100
  //       heartRate: this.getRandomValue(patient.heartRate, 60, 120), // ค่าจะอยู่ระหว่าง 60 - 120
  //       updated_date: new Date(), // อัปเดตเวลา
  //     }));
  //   }, 1000); // อัปเดตทุก 1 วินาที
  // }

  /**
   * ฟังก์ชันสุ่มค่า Oxygen หรือ HeartRate โดยให้ค่าขึ้นหรือลงแบบสุ่มทีละ 1-3 หน่วย
   */
  private getRandomValue(current: number, min: number, max: number): number {
    const change = Math.floor(Math.random() * 5) - 2; // สุ่มค่า -2 ถึง +2
    const newValue = current + change;
    return Math.min(max, Math.max(min, newValue)); // จำกัดค่าให้อยู่ในช่วง min-max
  }

  create(createPatientDto: CreatePatientDto): Promise<Patient> {
    return this.patientsRepository.save(createPatientDto);
  }
  // create(createPatientDto: CreatePatientDto): Patient {
  //   const newPatient: Patient = {
  //     id: this.patients.length + 1,
  //     ...createPatientDto,
  //   };
  //   this.patients.push(newPatient);
  //   return newPatient;
  // }

  getAllPatient(): Promise<Patient[]> {
    return this.patientsRepository.find();
  }

  // getAllPatient(): Patient[] {
  //   return this.patients;
  // }
  getPatientByID(id: number): Promise<Patient | null> {
    const patient = this.patientsRepository.findOneBy({ id: id });
    if (!patient) {
      throw new Error(`User with id ${id} not found`);
    }
    return patient;
  }
  // getPatientByID(id: number): Patient {
  //   const patient = this.patients.find((patient) => patient.id === id);
  //   if (!patient) {
  //     throw new NotFoundException(`Patient with id ${id} not found`);
  //   }
  //   return patient;
  // }
  updatePatient(id: number, updatePatientDto: UpdatePatientDto) {
    return this.patientsRepository.update(id, updatePatientDto);
  }
  // updatePatient(id: number, updatePatientDto: UpdatePatientDto): Patient {
  //   const patient = this.getPatientByID(id);
  //   if (!patient) {
  //     throw new Error(`User with id ${id} not found`);
  //   }
  //   Object.assign(patient, updatePatientDto);
  //   return patient;
  // }
  async deletePatient(id: number) {
    const patient = await this.patientsRepository.findOneBy({ id: id });
    if (!patient) {
      throw new Error(`User with id ${id} not found`);
    }
    return this.patientsRepository.remove(patient);
  }
  // deletePatient(id: number): boolean {
  //   const index = this.patients.findIndex((patient) => patient.id === id);
  //   if (index === -1) {
  //     throw new NotFoundException(`Patient with id ${id} not found`);
  //   }
  //   this.patients.splice(index, 1);
  //   return true;
  // }
}
