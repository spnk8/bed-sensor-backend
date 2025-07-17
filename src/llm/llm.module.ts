// src/llm/llm.module.ts
import { Module } from '@nestjs/common';
import { LlmService } from './llm.service';
import { LLMController } from './llm.controller';
import { PatientService } from 'src/patient/patient.service';
import { Patient } from 'src/patient/entities/patient.entity';
import { TypeOrmModule } from '@nestjs/typeorm';

@Module({
  imports: [TypeOrmModule.forFeature([Patient])],
  providers: [LlmService, PatientService],
  controllers: [LLMController],
  exports: [LlmService, TypeOrmModule],
})
export class LlmModule {}
