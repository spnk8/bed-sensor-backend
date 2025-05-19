import { PartialType, ApiProperty } from '@nestjs/swagger';
import { CreateUserDto } from './create-user.dto';

export class UpdateUserDto extends PartialType(CreateUserDto) {
  @ApiProperty({
    example: 1,
    description: 'Role ID of the user',
    required: false,
  })
  role_id?: number;

  @ApiProperty({
    example: 2,
    description: 'Department ID of the user',
    required: false,
  })
  department_id?: number;

  @ApiProperty({
    example: 'John Doe',
    description: 'Full name of the user',
    required: false,
  })
  name?: string;

  @ApiProperty({
    example: 'john.doe@example.com',
    description: 'Email address of the user',
    required: false,
  })
  email?: string;

  @ApiProperty({
    example: 'password123',
    description: 'User password',
    required: false,
  })
  password?: string;

  @ApiProperty({
    example: '0891234567',
    description: 'Phone number of the user',
    required: false,
  })
  tel?: string;

  @ApiProperty({
    example: '2025-03-22T10:00:00Z',
    description: 'Date when the user was created',
    format: 'date-time',
    required: false,
  })
  created_date?: string;

  @ApiProperty({
    example: '2025-03-22T12:00:00Z',
    description: 'Date when the user was last updated',
    format: 'date-time',
    required: false,
  })
  updated_date?: string;
}
