import { Module } from '@nestjs/common';
import { PatientService } from './patient.service';
import { PatientController } from './patient.controller';
import { PatientGateway } from './patient.gateway';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Patient } from './entities/patient.entity';
import { MqttModule } from '../mqtt/mqtt.module';
import { NotificationSettingModule } from '../notification-setting/notification-setting.module';
import { NotificationModule } from '../notification/notification.module';

@Module({
  imports: [
    TypeOrmModule.forFeature([Patient]),
    MqttModule,
    NotificationSettingModule,
    NotificationModule,
  ],
  controllers: [PatientController],
  providers: [PatientService, PatientGateway],
  exports: [PatientService, TypeOrmModule],
})
export class PatientModule {}
