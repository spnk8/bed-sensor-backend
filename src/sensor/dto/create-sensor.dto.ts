import { IsString, IsOptional } from 'class-validator';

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

  sensorType_Id: number;
}
