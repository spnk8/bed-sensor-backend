import { Module } from '@nestjs/common';
import { PatientService } from './Patient.service';
import { PatientController } from './Patient.controller';

@Module({
  controllers: [PatientController],
  providers: [PatientService],
})
export class PatientModule {}
