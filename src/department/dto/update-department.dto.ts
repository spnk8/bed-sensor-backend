import { PartialType, ApiProperty } from '@nestjs/swagger';
import { CreateDepartmentDto } from './create-department.dto';

export class UpdateDepartmentDto extends PartialType(CreateDepartmentDto) {
  @ApiProperty({ example: 1 })
  id: number;

  @ApiProperty({
    example: '2025-08-29T10:00:00Z',
    format: 'date-time',
    required: false,
  })
  created_at?: Date;

  @ApiProperty({
    example: '2025-08-29T12:00:00Z',
    format: 'date-time',
    required: false,
  })
  updated_at?: Date;
}
