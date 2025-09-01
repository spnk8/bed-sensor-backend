import { ApiProperty } from '@nestjs/swagger';

export class CreateDepartmentBuildingDto {
  @ApiProperty({ example: 1, description: 'Department ID' })
  department_id: number;

  @ApiProperty({ example: 2, description: 'Building ID' })
  building_id: number;

  @ApiProperty({ example: 3, description: 'Floor ID' })
  floor_id: number;
}
