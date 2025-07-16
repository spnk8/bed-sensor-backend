// src/llm/llm.service.ts
import { Injectable } from '@nestjs/common';
import axios from 'axios';
@Injectable()
export class LlmService {
  private readonly ollamaUrl = 'http://127.0.0.1:11434/api/generate';

  async summarizePatient(patient: {
    name: string;
    sex: string;
    birthDate: string;
    oxygen: number;
    heartRate: number;
    remark?: string;
  }): Promise<string> {
    const prompt = `
ผู้ป่วยชื่อ ${patient.name} เพศ ${patient.sex} เกิดเมื่อ ${patient.birthDate}
มีค่าออกซิเจน ${patient.oxygen} และอัตราการเต้นของหัวใจ ${patient.heartRate}
หมายเหตุเพิ่มเติม: ${patient.remark ?? 'ไม่มี'}
กรุณาสรุปอาการหรือข้อควรระวังของผู้ป่วยนี้เป็นประโยคสั้น ๆ
`;

    interface OllamaResponse {
      response: string;
    }

    const response = await axios.post<OllamaResponse>(this.ollamaUrl, {
      model: 'mistral', // หรือ 'llama3', 'phi3'
      prompt,
      stream: false, // สำคัญ: ปิด stream เพื่อให้ NestJS อ่านง่าย
    });

    return response.data.response;
  }
}
