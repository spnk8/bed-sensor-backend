import { ApiProperty } from '@nestjs/swagger';

export class CreateDepartmentDto {
  @ApiProperty({ example: 'ผ่าตัด', description: 'Department name' })
  name: string;
}
