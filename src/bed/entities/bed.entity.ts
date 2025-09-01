import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
  CreateDateColumn,
  UpdateDateColumn,
} from 'typeorm';
import { DepartmentBuilding } from 'src/department_building/entities/department-building.entity';
// import { Patient } from 'src/patients/entities/patient.entity';
// import { Sensor } from 'src/sensors/entities/sensor.entity';

@Entity('bed')
export class Bed {
  @PrimaryGeneratedColumn()
  bed_id: number;

  @Column()
  department_building_id: number;

  @Column({ nullable: true })
  patient_id: number;

  @Column({ nullable: true })
  sensor_id: number;

  @CreateDateColumn()
  created_at: Date;

  @UpdateDateColumn()
  updated_at: Date;

  @ManyToOne(() => DepartmentBuilding, (db) => db.beds, { eager: true })
  @JoinColumn({ name: 'department_building_id' })
  departmentBuilding: DepartmentBuilding;

  //   @ManyToOne(() => Patient, (patient) => patient.beds, { eager: true, nullable: true })
  //   @JoinColumn({ name: 'patient_id' })
  //   patient: Patient;

  //   @ManyToOne(() => Sensor, (sensor) => sensor.beds, { eager: true, nullable: true })
  //   @JoinColumn({ name: 'sensor_id' })
  //   sensor: Sensor;
}
