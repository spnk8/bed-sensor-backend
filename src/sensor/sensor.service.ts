import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Sensor } from './entities/sensor.entity';
import { CreateSensorDto } from './dto/create-sensor.dto';
import { UpdateSensorDto } from './dto/update-sensor.dto';

@Injectable()
export class SensorsService {
  constructor(
    @InjectRepository(Sensor)
    private readonly sensorRepository: Repository<Sensor>,
  ) {}

  findAll() {
    return this.sensorRepository.find();
  }

  findOneByID(id: number) {
    return this.sensorRepository.findOneBy({ id });
  }

  async create(createDto: CreateSensorDto): Promise<Sensor> {
    const newSensor = this.sensorRepository.create({
      ...createDto,
      created_at: new Date(),
      updated_at: new Date(),
    });
    console.log(newSensor);
    return this.sensorRepository.save(newSensor);
  }

  async update(id: number, updateDto: UpdateSensorDto): Promise<Sensor> {
    const sensor = await this.sensorRepository.findOneBy({ id });
    if (!sensor) throw new NotFoundException('Sensor not found');

    const updated = this.sensorRepository.merge(sensor, {
      ...updateDto,
      updated_at: new Date(),
    });
    return this.sensorRepository.save(updated);
  }

  async remove(id: number): Promise<void> {
    const sensor = await this.sensorRepository.findOneBy({ id });
    if (!sensor) throw new NotFoundException('Sensor not found');
    await this.sensorRepository.remove(sensor);
  }
}
