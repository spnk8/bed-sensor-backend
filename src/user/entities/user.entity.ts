import { Column, Entity, PrimaryGeneratedColumn } from "typeorm";
@Entity()
export class User {
  @PrimaryGeneratedColumn()
  id: number;
  @Column()
  role_id: number;
  @Column()
  user_id: number;
  @Column()
  sites_id: string;
  @Column()
  user_name: string;
  @Column()
  user_password: string;
  @Column()
  name: string;
    @Column()
  last_name: string;
    @Column()
  build_id: string;
  @Column()
  status: string;
    @Column()
  roles_code: string;
      @Column()
  floor_id: string;
  @Column()
  created_at: string;
  @Column()
  updated_at: string;
  
}
