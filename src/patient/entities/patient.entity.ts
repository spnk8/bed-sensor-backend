import { Column, Entity, PrimaryGeneratedColumn } from 'typeorm';

@Entity()
export class Patient {
  @PrimaryGeneratedColumn()
  patient_id: number;
  patient_id: number;
  @Column()
  sensors_id: number;
  sensors_id: number;
  @Column()
  device_id: number;
  device_id: number;
  @Column()
  broker_id: number;
  broker_id: number;
  @Column()
  name: string;
  @Column()
  birthDate: Date;
  @Column()
  created_at: Date;
  created_at: Date;
  @Column()
  status: number;
  @Column()
  telFam: string;
  @Column()
  image: string;
  @Column()
  position: number;
  @Column()
  sex: string;
  @Column()
  remark: string;
  @Column()
  oxygen: number;
  @Column()
  heartRate: number;
  @Column()
  create_date: Date;
  @Column()
  update_date: Date;
  @Column()
  create_user_id: number;
  @Column()
  update_user_id: number;
  @Column()
  updated_at: Date;
}
