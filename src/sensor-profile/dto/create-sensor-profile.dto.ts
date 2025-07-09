import { IsNumber, IsObject } from 'class-validator';

export class CreateSensorProfileDto {
  @IsNumber()
  sensorType_Id: number;

  @IsObject()
  config: Record<string, any>;
}
