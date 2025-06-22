import { Column, Entity, PrimaryGeneratedColumn } from 'typeorm';

@Entity()
export class Roles {
  @PrimaryGeneratedColumn()
  id: number;
  @Column()
  roles_name: string;
  @Column()
  desc: string;
  @Column()
  created_at: string;
  @Column()
  updated_at: string;
  @Column()
  roles_code: string;
}
