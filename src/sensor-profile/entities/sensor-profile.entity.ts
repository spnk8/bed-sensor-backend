import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  CreateDateColumn,
  UpdateDateColumn,
  JoinColumn,
  OneToOne,
} from 'typeorm';
import { Sensor } from 'src/sensor/entities/sensor.entity';

@Entity()
export class SensorProfile {
  @PrimaryGeneratedColumn()
  id: number;

  @OneToOne(() => Sensor, (sensor) => sensor.sensor_profile)
  @JoinColumn({ name: 'sensorId' })
  sensor: Sensor;

  @Column()
  sensorType_Id: number;

  @Column({ type: 'json' })
  config: any;

  @CreateDateColumn()
  created_at: Date;

  @UpdateDateColumn()
  updated_at: Date;
}
