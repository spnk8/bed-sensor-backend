import { ApiProperty } from '@nestjs/swagger';
import { IsString, IsNumber, IsUUID } from 'class-validator';

export class CreateSiteDto {
  @ApiProperty({
    example: 'โรงพยาบาลบ้านรักษ์',
    description: 'ชื่อของสถานที่ (Site name)',
  })
  @IsString()
  sites_name: string;

  @ApiProperty({
    example: 13.7563,
    description: 'ละติจูด (Latitude) ความแม่นยำ 6 ตำแหน่ง',
    type: 'number',
    format: 'float',
  })
  @IsNumber()
  lat: number;

  @ApiProperty({
    example: 100.5018,
    description: 'ลองจิจูด (Longitude) ความแม่นยำ 6 ตำแหน่ง',
    type: 'number',
    format: 'float',
  })
  @IsNumber()
  lng: number;

  @ApiProperty({
    example: '123/45 ถ.พหลโยธิน เขตบางเขน กรุงเทพฯ',
    description: 'ที่อยู่ของสถานที่',
  })
  @IsString()
  address: string;

  @ApiProperty({
    example: 'type-001',
    description: 'รหัสประเภทสถานพยาบาล (FK)',
  })
  @IsUUID()
  sites_type_id: number;

  @ApiProperty({ example: 'province-001', description: 'รหัสจังหวัด (FK)' })
  @IsUUID()
  prov_id: number;

  @ApiProperty({ example: 'GLOBAL-SITE-001', description: 'Global site ID' })
  @IsString()
  site_global: string;
}
