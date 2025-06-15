import { Column, Entity, PrimaryGeneratedColumn } from 'typeorm';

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
  @Column()
  sensorType_id: number;
  @Column()
  created_at: Date;
  @Column()
  updated_at: Date;
}
