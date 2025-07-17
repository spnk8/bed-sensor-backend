import { SensorProfile } from 'src/sensor-profile/entities/sensor-profile.entity';
import { Column, Entity, OneToOne, PrimaryGeneratedColumn } from 'typeorm';

@Entity()
export class Sensor {
  @PrimaryGeneratedColumn()
  id: number;
  @Column()
  mac: string;
  @Column()
  name: string;
  @Column({ nullable: true })
  desc?: string;
  @Column({ nullable: true })
  hash?: string;
  @Column()
  sensorType_Id: number;
  @OneToOne(() => SensorProfile, (profile) => profile.sensor)
  sensor_profile: SensorProfile;
  @Column()
  created_at: Date;
  @Column()
  updated_at: Date;
}
