import { ApiProperty } from '@nestjs/swagger';

export class CreatePatientDto {
  @ApiProperty({ example: 101, description: 'Bed ID assigned to the patient' })
  sensors_id: number;

  @ApiProperty({
    example: 10,
    description: 'Room ID where the patient is admitted',
  })
  device_id: number;

  @ApiProperty({
    example: 5,
    description: 'Department ID where the patient is assigned',
  })
  broker_id: number;

  @ApiProperty({ example: 'John Doe', description: 'Full name of the patient' })
  name: string;

  @ApiProperty({
    example: '1990-05-20',
    description: 'Patient birth date',
    format: 'date',
  })
  birthDate: Date;

  @ApiProperty({
    example: '2025-03-22T10:00:00Z',
    description: 'Date of admission',
    format: 'date-time',
  })
  admitDate: Date;

  @ApiProperty({
    example: 1,
    description: 'Patient status (0: inactive, 1: active)',
  })
  status: 0 | 1;

  @ApiProperty({ example: '0891234567', description: 'Family contact number' })
  telFam: string;

  @ApiProperty({
    example: '/uploads/patient123.jpg',
    description: 'Patient image path',
  })
  image: string;

  @ApiProperty({ example: 3, description: 'Patient position (1-5)' })
  position: 1 | 2 | 3 | 4 | 5;

  @ApiProperty({
    example: 'M',
    description: 'Gender of the patient (M: Male, F: Female)',
  })
  sex: 'F' | 'M';

  @ApiProperty({
    example: 'Needs oxygen support',
    description: 'Additional remarks',
  })
  remark: string;

  @ApiProperty({ example: 95, description: 'Oxygen level of the patient' })
  oxygen: number;

  @ApiProperty({ example: 75, description: 'Heart rate of the patient' })
  heartRate: number;

  @ApiProperty({
    example: '2025-03-22T10:00:00Z',
    description: 'Date created',
    format: 'date-time',
  })
  create_date: Date;

  @ApiProperty({
    example: '2025-03-22T12:00:00Z',
    description: 'Date last updated',
    format: 'date-time',
  })
  update_date: Date;
  created_at: Date;
  updated_at: Date;

  @ApiProperty({ example: 101, description: 'Bed ID assigned to the patient' })
  floor_id: number;

  @ApiProperty({ example: 101, description: 'Bed ID assigned to the patient' })
  room_id: number;

  @ApiProperty({ example: 101, description: 'Bed ID assigned to the patient' })
  bed_id: number;
}
