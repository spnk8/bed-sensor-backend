import { IsString, IsOptional, IsNumber } from 'class-validator';

export class CreateSensorDto {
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
