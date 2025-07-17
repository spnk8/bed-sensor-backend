// src/patient/patient.controller.ts
import { Controller, Get, Param } from '@nestjs/common';
import { LlmService } from 'src/llm/llm.service';
import { PatientService } from 'src/patient/patient.service';

@Controller('llm-patient')
export class LLMController {
  constructor(
    private readonly llmService: LlmService,
    private readonly patientService: PatientService,
  ) {}

  @Get('summary/:id')
  async getSummary(@Param('id') id: string) {
    const patient = await this.patientService.getPatientByID(+id);
    if (!patient) {
      return { summary: 'ไม่พบข้อมูลผู้ป่วย' };
    }

    const summary = await this.llmService.summarizePatient({
      remark: patient.remark,
      oxygen: patient.oxygen,
      heartRate: patient.heartRate,
    });

    return { summary };
  }

  @Get('summary/')
  getAllSummaries() {
    console.log('all patient summaries');
  }
}
