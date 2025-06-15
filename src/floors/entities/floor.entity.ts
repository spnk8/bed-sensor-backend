import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  CreateDateColumn,
  UpdateDateColumn,
} from 'typeorm';
import { Building } from '../../buildings/entities/building.entity';

@Entity('floors')
export class Floor {
  @PrimaryGeneratedColumn()
  floor_id: number;

  @Column({ length: 60 })
  floor_name: string;

  @Column({ length: 60 })
  floor_name_th: string;

  @Column({ length: 255, nullable: true })
  remark: string;

  @CreateDateColumn()
  created_at: Date;

  @UpdateDateColumn()
  updated_at: Date;

  @Column()
  build_id: number;
}
