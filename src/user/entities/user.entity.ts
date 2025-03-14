import { Column, Entity, PrimaryGeneratedColumn } from "typeorm";
@Entity()
export class User {
  @PrimaryGeneratedColumn()
  id: number;
  @Column()
  role_id: number;
  @Column()
  department_id: number;
  @Column()
  name: string;
  @Column()
  email: string;
  @Column()
  password: string;
  @Column()
  tel: string;
  @Column()
  created_date: string;
  @Column()
  updated_date: string;
}
