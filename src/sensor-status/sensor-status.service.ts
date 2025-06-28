import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { MasterStatus } from './entities/sensor-status.entity';
import { CreateSensorStatusDto } from './dto/create-sensor-status.dto';
import { UpdateSensorStatusDto } from './dto/update-sensor-status.dto';

@Injectable()
export class SensorStatusService {
  constructor(
    @InjectRepository(MasterStatus)
    private readonly sensorStatusRepository: Repository<MasterStatus>,
  ) {}

  findAll() {
    return this.sensorStatusRepository.find();
  }

  findOneByID(id: number) {
    return this.sensorStatusRepository.findOneBy({ id });
  }

  async create(createDto: CreateSensorStatusDto): Promise<MasterStatus> {
    const newSensor = this.sensorStatusRepository.create({
      ...createDto,
      created_at: new Date(),
      updated_at: new Date(),
    });
    console.log(newSensor);
    return this.sensorStatusRepository.save(newSensor);
  }

  async update(
    id: number,
    updateDto: UpdateSensorStatusDto,
  ): Promise<MasterStatus> {
    const sensor = await this.sensorStatusRepository.findOneBy({ id });
    if (!sensor) throw new NotFoundException('Sensor not found');

    const updated = this.sensorStatusRepository.merge(sensor, {
      ...updateDto,
      updated_at: new Date(),
    });
    return this.sensorStatusRepository.save(updated);
  }

  async remove(id: number): Promise<void> {
    const sensor = await this.sensorStatusRepository.findOneBy({ id });
    if (!sensor) throw new NotFoundException('Sensor not found');
    await this.sensorStatusRepository.remove(sensor);
  }
}
