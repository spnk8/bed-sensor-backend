import { PartialType, ApiProperty } from '@nestjs/swagger';
import {
  CreateDepartmentDto,
  DepartmentMappingDto,
} from './create-department.dto';
import { IsOptional, IsInt, ValidateNested, IsArray } from 'class-validator';
import { Type } from 'class-transformer';

export class UpdateDepartmentDto extends PartialType(CreateDepartmentDto) {
  @ApiProperty({ example: 1 })
  @IsInt()
  @IsOptional() // อัปเดต id ไม่จำเป็นต้องใส่เสมอ
  id?: number;

  @ApiProperty({
    example: '2025-08-29T10:00:00Z',
    format: 'date-time',
    required: false,
  })
  @IsOptional()
  created_at?: Date;

  @ApiProperty({
    example: '2025-08-29T12:00:00Z',
    format: 'date-time',
    required: false,
  })
  @IsOptional()
  updated_at?: Date;

  @IsOptional()
  @IsArray()
  @ValidateNested({ each: true })
  @Type(() => DepartmentMappingDto)
  mappings?: DepartmentMappingDto[];
}
