import { Module } from '@nestjs/common';
import { SensorsController } from './sensor.controller';
import { SensorsService } from './sensor.service';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Sensor } from './entities/sensor.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Sensor])],
  providers: [SensorsService],
  controllers: [SensorsController],
  exports: [SensorsService, TypeOrmModule],
})
export class SensorsModule {}
