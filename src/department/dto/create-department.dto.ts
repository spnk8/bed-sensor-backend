import {
  IsNotEmpty,
  IsString,
  IsArray,
  ArrayNotEmpty,
  IsInt,
} from 'class-validator';

export class CreateDepartmentDto {
  @IsNotEmpty()
  @IsString()
  department_name: string;

  @IsArray()
  @ArrayNotEmpty()
  @IsInt({ each: true })
  building_ids: number[];

  @IsArray()
  @ArrayNotEmpty()
  @IsInt({ each: true })
  floor_ids: number[];
}
