import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
} from 'typeorm';
import { User } from './user.entity';

@Entity('patient')
export class Patient {
  @PrimaryGeneratedColumn()
  id: number;

  @Column()
  status: string;

  @Column({ name: 'site_id' })
  siteId: number;

  @Column({ name: 'department_id' })
  departmentId: number;

  @Column({ nullable: true })
  birthDate: Date;

  @Column({ nullable: true })
  sex: string;

  @Column({ name: 'created_at', type: 'timestamp' })
  createdAt: Date;
}
