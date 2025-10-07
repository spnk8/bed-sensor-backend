import {
  Entity,
  Column,
  PrimaryGeneratedColumn,
  CreateDateColumn,
  UpdateDateColumn,
  OneToMany,
} from 'typeorm';
import { DepartmentBuilding } from 'src/department_building/entities/department-building.entity';

@Entity('departments')
export class Department {
  [x: string]: any;
  @PrimaryGeneratedColumn({ name: 'department_id' })
  id: number;

  @Column({ name: 'department_name', type: 'varchar', length: 255 })
  name: string;

  @CreateDateColumn()
  created_at: Date;

  @UpdateDateColumn()
  updated_at: Date;

  @OneToMany(() => DepartmentBuilding, (db) => db.department)
  departmentBuildings: DepartmentBuilding[];
}
