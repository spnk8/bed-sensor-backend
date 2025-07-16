// src/patient/patient.controller.ts
import { Controller, Get, Param } from '@nestjs/common';
import { LlmService } from 'src/llm/llm.service';

@Controller('llm-patient')
export class LLMController {
  constructor(private readonly llmService: LlmService) {}

  @Get('summary/:id')
  async getSummary(@Param('id') id: string) {
    // ตัวอย่าง mock data (จริง ๆ ควรโหลดจาก DB)
    const patient = {
      id: +id,
      name: 'นายสมชาย ใจดี',
      sex: 'ชาย',
      birthDate: '1965-10-01',
      oxygen: 88,
      heartRate: 110,
      remark: 'เหนื่อยง่าย มีโรคประจำตัว',
    };

    const summary = await this.llmService.summarizePatient(patient);
    return { summary };
  }

  @Get('summary/')
  getAllSummaries() {
    console.log('Fetching all patient summaries');
  }
}
