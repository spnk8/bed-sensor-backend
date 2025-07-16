// src/llm/llm.module.ts
import { Module } from '@nestjs/common';
import { LlmService } from './llm.service';
import { LLMController } from './llm.controller';

@Module({
  providers: [LlmService],
  controllers: [LLMController],
  exports: [LlmService],
})
export class LlmModule {}
