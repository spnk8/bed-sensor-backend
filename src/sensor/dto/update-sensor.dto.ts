import { PartialType } from '@nestjs/swagger';
import { CreateSensorDto } from './create-sensor.dto';
import { IsString, IsOptional, IsNumber } from 'class-validator';

export class UpdateSensorDto extends PartialType(CreateSensorDto) {
  @IsString()
  mac: string;

  @IsString()
  name: string;

  @IsOptional()
  @IsString()
  desc: string;

  @IsOptional()
  @IsString()
  hash: string;

  @IsNumber()
  sensorType_Id: number;
}
