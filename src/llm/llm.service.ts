import { Injectable } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { GoogleGenerativeAI } from '@google/generative-ai';
// import axios from 'axios';

@Injectable()
export class LlmService {
  private genAI: GoogleGenerativeAI;
  constructor(private configService: ConfigService) {
    // const apiKey = this.configService.get<string>('GEMINI_API_KEY');
    // if (!apiKey) {
    //   throw new Error('GEMINI_API_KEY is not defined in configuration');
    // }
    // this.genAI = new GoogleGenerativeAI(apiKey);
    // console.log('Google Generative AI initialized with API key');
  }

  // private get ollamaUrl(): string {
  //   return this.configService.get<string>(
  //     'OLLAMA_URL',
  //     'http://127.0.0.1:11434/api/generate',
  //   );
  // }

  // private get ollamaModel(): string {
  //   return this.configService.get<string>('OLLAMA_MODEL', 'llama2');
  // }

  async summarizePatient(patient: { remark?: string }): Promise<string> {
    const prompt = `
ข้อมูลผู้ป่วย:
- หมายเหตุ: ${patient.remark ?? 'ไม่มี'}

กรุณาสรุปเฉพาะ "ใจความสำคัญ" ของอาการหรือข้อควรระวัง ให้เป็นประโยคสั้นที่สุด ไม่เกิน 1 บรรทัด ภาษาไทย
ตัวอย่าง: "ผู้ป่วยมีอาการออกซิเจนต่ำ ควรเฝ้าระวังอาการหายใจลำบาก" หรือ "ผู้ป่วยมีอัตราการเต้นของหัวใจสูง ควรตรวจสอบสาเหตุ" หรือ "ไม่มีอาการผิดปกติที่สำคัญ"
`;

    const model = this.genAI.getGenerativeModel({ model: 'gemini-1.5-flash' });
    const result = await model.generateContent(prompt);
    const text = result.response.text();
    return text.trim();
  }
}
