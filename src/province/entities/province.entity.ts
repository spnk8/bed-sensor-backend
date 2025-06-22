
import { Column, Entity, PrimaryGeneratedColumn } from 'typeorm';
@Entity()

export class Province {
      @PrimaryGeneratedColumn()
    id: number;
      @Column()

  prov_code: number;
    @Column()

  prov_name: string;
    @Column()

  prov_name_th: string;
    @Column()

  hash: string;
    @Column()

  remark: string;
    @Column()

  geo_id: number;
    @Column()

  created_at: Date;
    @Column()

  updated_at: Date;
}
