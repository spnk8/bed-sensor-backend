import { Module } from '@nestjs/common';
import { PatientService } from './patient.service';
import { PatientController } from './patient.controller';
import { PatientGateway } from './patient.gateway';

@Module({
  controllers: [PatientController],
  providers: [PatientService, PatientGateway],
})
export class PatientModule {}
