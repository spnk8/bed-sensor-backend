import { Column, Entity, PrimaryGeneratedColumn } from 'typeorm';

@Entity()
export class Patient {
  @PrimaryGeneratedColumn()
  patient_id: number;
  @Column({ name: 'sensor_id' }) 
  sensors_id: number;
  @Column()
  name: string;
  @Column()
  birthDate: Date;
  @Column()
  status: number;
  @Column()
  telFam: string;
  @Column()
  image: string;
  @Column()
  sex: string;
  @Column()
  remark: string;
  @Column()
  oxygen: number;
  @Column()
  heartRate: number;
  @Column({ name: 'created_at' })
  created_date: Date;
  @Column({ name: 'updated_at' })
  updated_date: Date;
  @Column()
  create_user_id: number;
  @Column()
  update_user_id: number;
  @Column()
  room_id: number;
  @Column()
  floor_id: number;
  @Column()
  bed_id: number;
  @Column()
  admitDate: Date;
}
