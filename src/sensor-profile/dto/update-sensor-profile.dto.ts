import { PartialType } from '@nestjs/swagger';
import { CreateSensorProfileDto } from './create-sensor-profile.dto';
import { IsNumber, IsObject } from 'class-validator';

export class UpdateSensorProfileDto extends PartialType(
  CreateSensorProfileDto,
) {
  @IsNumber()
  sensorType_Id: number;

  @IsObject()
  config: Record<string, any>;
}
