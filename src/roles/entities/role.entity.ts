import { Column, Entity, PrimaryGeneratedColumn } from 'typeorm';

@Entity()
export class Role {
  @PrimaryGeneratedColumn()
  id: number;
  @Column()
  roles_name: string;
  @Column()
  desc: string;
  @Column()
  created_at: number;
  @Column()
  updated_at: string;
  @Column()
  roles_code: string;
}
