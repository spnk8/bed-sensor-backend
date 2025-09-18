import { Injectable } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { GoogleGenerativeAI } from '@google/generative-ai';
import axios from 'axios';

@Injectable()
export class LlmService {
  private genAI: GoogleGenerativeAI;
  private get ollamaUrl(): string {
    return this.configService.get<string>(
      'OLLAMA_URL',
      'http://127.0.0.1:11434/api/generate',
    );
  }

  constructor(private configService: ConfigService) {
    // const apiKey = this.configService.get<string>('GEMINI_API_KEY');
    // if (!apiKey) {
    //   throw new Error('GEMINI_API_KEY is not defined in configuration');
    // }
    // this.genAI = new GoogleGenerativeAI(apiKey);
    // console.log('Google Generative AI initialized with API key');
  }

  async summarizePatient(patient: {
    remark?: string;
    oxygen?: number;
    heartRate?: number;
  }): Promise<string> {
    const prompt = `
ข้อมูลผู้ป่วย:
- หมายเหตุ: ${patient.remark ?? 'ไม่มี'}
- ค่าหัวใจ: ${patient.heartRate ?? 'ไม่พบข้อมูล'}
- ค่าออกซิเจนในเลือด: ${patient.oxygen ?? 'ไม่พบข้อมูล'}
คำสั่ง:  
กรุณาสรุป *ใจความสำคัญ* ของอาการหรือจุดที่ควรระวังเป็นประโยคสั้นที่สุด  
- ไม่เกิน 2 บรรทัด
- ถ้าเป็นไปได้ ให้ใช้คำที่ง่าย เข้าใจได้ทันที  
- ถ้าไม่มีข้อมูลสำคัญเลย ให้ตอบว่า “ไม่มีอาการน่าสงสัย”  
(ภาษาไทย) กำกับว่าใช้ Gemini
`;

    const model = this.genAI.getGenerativeModel({ model: 'gemini-1.5-flash' });
    const result = await model.generateContent(prompt);
    const text = result.response.text();
    return text.trim();
  }

  async summarizePatientMistral(patient: {
    remark?: string;
    oxygen?: number;
    heartRate?: number;
  }): Promise<string> {
    const prompt = `
ข้อมูลผู้ป่วย:
- หมายเหตุ: ${patient.remark ?? 'ไม่มี'}
- ค่าหัวใจ: ${patient.heartRate ?? 'ไม่พบข้อมูล'}
- ค่าออกซิเจนในเลือด: ${patient.oxygen ?? 'ไม่พบข้อมูล'}
คำสั่ง:  
กรุณาสรุป *ใจความสำคัญ* ของอาการหรือจุดที่ควรระวังเป็นประโยคสั้นที่สุด  
- ไม่เกิน 2 บรรทัด
- ถ้าเป็นไปได้ ให้ใช้คำที่ง่าย เข้าใจได้ทันที  
- ถ้าไม่มีข้อมูลสำคัญเลย ให้ตอบว่า “ไม่มีอาการน่าสงสัย”  
(ภาษาไทย)
`;

    interface OllamaResponse {
      response: string;
    }
    const response = await axios.post<OllamaResponse>(this.ollamaUrl, {
      model: 'mistral',
      prompt,
      stream: false, // สำคัญ: ปิด stream เพื่อให้ NestJS อ่านง่าย
    });
    return response.data.response;
  }
}
