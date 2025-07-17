import {
  Entity,
  Column,
  PrimaryGeneratedColumn,
  CreateDateColumn,
  UpdateDateColumn,
  ManyToOne,
} from 'typeorm';

@Entity('building')
export class Building {
  @PrimaryGeneratedColumn({ name: 'building_id' })
  id: number;

  @Column({ type: 'varchar', length: 60 })
  build_name: string;

  @Column({ type: 'float', precision: 10, scale: 6 })
  lat: number;

  @Column({ type: 'float', precision: 10, scale: 6 })
  lng: number;

  @Column()
  sites_id: number;

  @Column()
  global_id: number;

  @CreateDateColumn({ type: 'datetime' })
  created_at: Date;

  @UpdateDateColumn({ type: 'datetime' })
  updated_at: Date;
}
