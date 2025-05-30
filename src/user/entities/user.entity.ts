import { Column, Entity, PrimaryGeneratedColumn } from 'typeorm';

@Entity()
export class User {
  @PrimaryGeneratedColumn()
  id: number;
  @Column()
  user_id: number;
  @Column()
  profile_id: number;
  @Column()
  sites_id: number;
  @Column()
  user_name: string;
  @Column()
  user_password: string;
  @Column()
  name: string;
  @Column()
  last_name: string;
  @Column()
  build_id: number;
  @Column()
  created_at: string;
  @Column()
  status: string;
  @Column()
  role_id: number;
  @Column()
  floor_id: number;
  @Column()
  updated_at: string;
  @Column()
  roles_code: string;
}
