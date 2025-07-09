import {
  Body,
  Controller,
  Delete,
  Get,
  Param,
  Patch,
  Post,
} from '@nestjs/common';
import { SensorProfileService } from './sensor-profile.service';
import { ApiBearerAuth } from '@nestjs/swagger/dist/decorators/api-bearer.decorator';
import { CreateSensorProfileDto } from './dto/create-sensor-profile.dto';
import { SensorProfile } from './entities/sensor-profile.entity';
import { UpdateSensorProfileDto } from './dto/update-sensor-profile.dto';

@ApiBearerAuth() // 📌 ใช้ Authentication แบบ Bearer Token
@Controller('sensor-profile')
export class SensorProfileController {
  constructor(private readonly sensorsService: SensorProfileService) {}

  @Get()
  findAll() {
    return this.sensorsService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.sensorsService.findOneByID(+id);
  }

  @Post()
  async create(
    @Body() createSensorProfileDto: CreateSensorProfileDto,
  ): Promise<SensorProfile> {
    return await this.sensorsService.create(createSensorProfileDto);
  }

  @Patch(':id')
  async update(
    @Param('id') id: string,
    @Body() updateDto: UpdateSensorProfileDto,
  ): Promise<SensorProfile> {
    return await this.sensorsService.update(+id, updateDto);
  }

  @Delete(':id')
  async remove(@Param('id') id: string): Promise<void> {
    return await this.sensorsService.remove(+id);
  }
}
