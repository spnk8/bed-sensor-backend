import {
  Body,
  Controller,
  Delete,
  Get,
  Param,
  Patch,
  Post,
} from '@nestjs/common';
import { SensorsService } from './sensor.service';
import { ApiBearerAuth } from '@nestjs/swagger/dist/decorators/api-bearer.decorator';
import { CreateSensorDto } from './dto/create-sensor.dto';
import { Sensor } from './entities/sensor.entity';
import { UpdateSensorDto } from './dto/update-sensor.dto';

@ApiBearerAuth() // 📌 ใช้ Authentication แบบ Bearer Token
@Controller('sensors')
export class SensorsController {
  constructor(private readonly sensorsService: SensorsService) {}

  @Get()
  findAll() {
    return this.sensorsService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.sensorsService.findOneByID(+id);
  }

  @Post()
  async create(@Body() createSensorDto: CreateSensorDto): Promise<Sensor> {
    return await this.sensorsService.create(createSensorDto);
  }

  @Patch(':id')
  async update(
    @Param('id') id: string,
    @Body() updateDto: UpdateSensorDto,
  ): Promise<Sensor> {
    return await this.sensorsService.update(+id, updateDto);
  }

  @Delete(':id')
  async remove(@Param('id') id: string): Promise<void> {
    return await this.sensorsService.remove(+id);
  }
}
