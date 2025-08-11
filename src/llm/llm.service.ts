import { Injectable } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import axios from 'axios';

@Injectable()
export class LlmService {
  constructor(private configService: ConfigService) {}

  private get ollamaUrl(): string {
    return this.configService.get<string>('OLLAMA_URL', 'http://127.0.0.1:11434/api/generate');
  }

  private get ollamaModel(): string {
    return this.configService.get<string>('OLLAMA_MODEL', 'llama2');
  }

  async summarizePatient(patient: { remark?: string }): Promise<string> {
    const prompt = `
ข้อมูลผู้ป่วย:
- หมายเหตุ: ${patient.remark ?? 'ไม่มี'}

กรุณาสรุปเฉพาะ "ใจความสำคัญ" ของอาการหรือข้อควรระวัง ให้เป็นประโยคสั้นที่สุด ไม่เกิน 1 บรรทัด ภาษาไทย
ตัวอย่าง: "ผู้ป่วยมีอาการออกซิเจนต่ำ ควรเฝ้าระวังอาการหายใจลำบาก" หรือ "ผู้ป่วยมีอัตราการเต้นของหัวใจสูง ควรตรวจสอบสาเหตุ" หรือ "ไม่มีอาการผิดปกติที่สำคัญ"
`;

    interface OllamaResponse {
      response: string;
    }
    const response = await axios.post<OllamaResponse>(this.ollamaUrl, {
      model: this.ollamaModel, // ใช้ model จาก environment variable
      prompt,
      stream: false, // สำคัญ: ปิด stream เพื่อให้ NestJS อ่านง่าย
    });
    return response.data.response;
  }
}
