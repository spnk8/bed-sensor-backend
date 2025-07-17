// src/llm/llm.service.ts
import { Injectable } from '@nestjs/common';
import axios from 'axios';
@Injectable()
export class LlmService {
  private readonly ollamaUrl = 'http://127.0.0.1:11434/api/generate';

  async summarizePatient(patient: {
    oxygen: number;
    heartRate: number;
    remark?: string;
  }): Promise<string> {
    const prompt = `
ข้อมูลผู้ป่วย:
- ค่าออกซิเจน: ${patient.oxygen}
- อัตราการเต้นของหัวใจ: ${patient.heartRate}
- หมายเหตุ: ${patient.remark ?? 'ไม่มี'}

กรุณาสรุปเฉพาะ "ใจความสำคัญ" ของอาการหรือข้อควรระวัง ให้เป็นประโยคสั้นที่สุด ไม่เกิน 1 บรรทัด ภาษาไทย
ตัวอย่าง: "ผู้ป่วยมีอาการออกซิเจนต่ำ ควรเฝ้าระวังอาการหายใจลำบาก" หรือ "ผู้ป่วยมีอัตราการเต้นของหัวใจสูง ควรตรวจสอบสาเหตุ" หรือ "ไม่มีอาการผิดปกติที่สำคัญ"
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
