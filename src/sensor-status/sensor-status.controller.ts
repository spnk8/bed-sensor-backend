import {
  Body,
  Controller,
  Delete,
  Get,
  Param,
  Post,
  Put,
} from '@nestjs/common';
import { SensorStatusService } from './sensor-status.service';
import { ApiBearerAuth } from '@nestjs/swagger/dist/decorators/api-bearer.decorator';
import { CreateSensorStatusDto } from './dto/create-sensor-status.dto';
import { MasterStatus } from './entities/sensor-status.entity';
import { UpdateSensorStatusDto } from './dto/update-sensor-status.dto';

@ApiBearerAuth() // 📌 ใช้ Authentication แบบ Bearer Token
@Controller('master-status')
export class SensorStatusController {
  constructor(private readonly sensorStatusService: SensorStatusService) {}

  @Get()
  findAll() {
    return this.sensorStatusService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.sensorStatusService.findOneByID(+id);
  }

  @Post()
  async create(
    @Body() createSensorStatusDto: CreateSensorStatusDto,
  ): Promise<MasterStatus> {
    return await this.sensorStatusService.create(createSensorStatusDto);
  }

  @Put(':id')
  async update(
    @Param('id') id: string,
    @Body() updateDto: UpdateSensorStatusDto,
  ): Promise<MasterStatus> {
    return await this.sensorStatusService.update(+id, updateDto);
  }

  @Delete(':id')
  async remove(@Param('id') id: string): Promise<void> {
    return await this.sensorStatusService.remove(+id);
  }
}
