import { SensorProfile } from 'src/sensor-profile/entities/sensor-profile.entity';
import {
  Column,
  Entity,
  OneToOne,
  PrimaryGeneratedColumn,
  JoinColumn,
  ManyToOne,
} from 'typeorm';
import { Patient } from 'src/patient/entities/patient.entity';

@Entity()
export class Sensor {
  @PrimaryGeneratedColumn({ name: 'sensor_id' })
  id: number;
  @ManyToOne(() => Patient, (p) => p.sensors, { onDelete: 'SET NULL' })
  @JoinColumn({ name: 'patient_id' })
  patient: Patient | null;
  @Column({
    name: 'patient_id',
    type: 'int',
    nullable: true,
    insert: false,
    update: false,
  })
  readonly patientId: number | null;
  @Column()
  mac: string;
  @Column()
  name: string;
  @Column({ name: 'description', nullable: true })
  desc?: string;
  @Column({ nullable: true })
  hash?: string;
  @Column()
  sensorType_Id: number;
  @OneToOne(() => SensorProfile, (profile) => profile.sensor)
  sensor_profile: SensorProfile;
  @Column()
  created_at: Date;
  @Column()
  updated_at: Date;
}
