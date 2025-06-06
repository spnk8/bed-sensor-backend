import { SensorType } from 'src/sensor-type/entities/sensor-type.entity';
import {
  Column,
  Entity,
  JoinColumn,
  ManyToOne,
  PrimaryGeneratedColumn,
} from 'typeorm';

@Entity()
export class Sensor {
  @PrimaryGeneratedColumn()
  id: number;
  @Column()
  mac: string;
  @Column()
  name: string;
  @Column()
  desc: string;
  @Column()
  hash: string;
  @ManyToOne(() => SensorType)
  @JoinColumn({ name: 'sensortype_id' })
  sensorType: SensorType;
  @Column()
  created_at: Date;
  @Column()
  updated_at: Date;
}
