import { Injectable, NotFoundException } from '@nestjs/common';
import { CreatePatientDto } from './dto/create-patient.dto';
import { UpdatePatientDto } from './dto/update-patient.dto';
import { Patient } from './entities/patient.entity';

@Injectable()
export class PatientService {
  private patients: Patient[] = [
    {
      id: 1,
      name: 'John Doe',
      sex: 'Male',
      remarks: '',
      status: '',
      birthday: '1990-01-01',
      admissionDate: '2020-03-03',
    },
  ];

  create(createPatientDto: CreatePatientDto): Patient {
    const newPatient: Patient = {
      id: this.patients.length + 1,
      ...createPatientDto,
    };
    this.patients.push(newPatient);
    return newPatient;
  }

  getAllPatient(): Patient[] {
    return this.patients;
  }

  getPatientByID(id: number): Patient {
    const patient = this.patients.find((patient) => patient.id === id);
    if (!patient) {
      throw new NotFoundException(`Patient with id ${id} not found`);
    }
    return patient;
  }

  updatePatient(id: number, updatePatientDto: UpdatePatientDto): Patient {
    const patient = this.getPatientByID(id);
    if (!patient) {
      throw new Error(`User with id ${id} not found`);
    }
    Object.assign(patient, updatePatientDto);
    return patient;
  }

  deletePatient(id: number): boolean {
    const index = this.patients.findIndex((patient) => patient.id === id);
    if (index === -1) {
      throw new NotFoundException(`Patient with id ${id} not found`);
    }
    this.patients.splice(index, 1);
    return true;
  }
}
