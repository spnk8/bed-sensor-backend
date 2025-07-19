// src/llm/llm.module.ts
import { Module } from '@nestjs/common';
import { LlmService } from './llm.service';
import { LLMController } from './llm.controller';
import { PatientModule } from '../patient/patient.module'; // <-- ต้อง import Module

@Module({
  imports: [PatientModule], 
  providers: [LlmService],
  controllers: [LLMController],
  exports: [LlmService],
})
export class LlmModule {}
