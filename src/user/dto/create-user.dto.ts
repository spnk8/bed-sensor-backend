import { ApiProperty } from '@nestjs/swagger';

export class CreateUserDto {
  @ApiProperty({ example: 1, description: 'Role ID of the user' })
  role_id: number;

  @ApiProperty({ example: 2, description: 'Department ID of the user' })
  department_id: number;

  @ApiProperty({ example: 'John Doe', description: 'Full name of the user' })
  name: string;

  @ApiProperty({
    example: 'john.doe@example.com',
    description: 'Email address of the user',
  })
  email: string;

  @ApiProperty({ example: 'password123', description: 'User password' })
  password: string;

  @ApiProperty({
    example: '0891234567',
    description: 'Phone number of the user',
  })
  tel: string;

  @ApiProperty({
    example: '2025-03-22T10:00:00Z',
    description: 'Date when the user was created',
    format: 'date-time',
  })
  created_date: string;

  @ApiProperty({
    example: '2025-03-22T12:00:00Z',
    description: 'Date when the user was last updated',
    format: 'date-time',
  })
  updated_date: string;
}
