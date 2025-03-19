import { Column, Entity, PrimaryGeneratedColumn } from 'typeorm';

@Entity()
export class Patient {
  @PrimaryGeneratedColumn()
  id: number;
  @Column()
  bedID: number;
  @Column()
  roomID: number;
  @Column()
  departmentID: number;
  @Column()
  name: string;
  @Column()
  birthDate: Date;
  @Column()
  admitDate: Date;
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
  created_date: Date;
  @Column()
  updated_date: Date;
}
