import { PartialType } from '@nestjs/swagger';
import { CreateProvinceDto } from './create-province.dto';

export class UpdateProvinceDto extends PartialType(CreateProvinceDto) {
  id: number;
  prov_code: number;
  prov_name: string;
  prov_name_th: string;
  hash: string;
  remark: string;
  geo_id: number;
  created_at: Date;
  updated_at: Date;
}
