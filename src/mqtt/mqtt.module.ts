import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Sensor } from '../sensor/entities/sensor.entity';
import { MqttService } from './mqtt.service';

@Module({
  imports: [TypeOrmModule.forFeature([Sensor])],
  providers: [MqttService],
  exports: [MqttService],
})
export class MqttModule {}
