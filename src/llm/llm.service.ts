import { Injectable } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { GoogleGenerativeAI } from '@google/generative-ai';
import { DataSource } from 'typeorm';
import axios from 'axios';

@Injectable()
export class LlmService {
  private genAI: GoogleGenerativeAI;
  private readonly dataSource: DataSource;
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
    // this.dataSource = new DataSource({
    //   type: 'mysql',
    //   host: this.configService.get<string>('DB_HOST', 'localhost'),
    //   port: this.configService.get<number>('DB_PORT', 3306),
    //   username: this.configService.get<string>('DB_USERNAME', 'root'),
    //   password: this.configService.get<string>('DB_PASSWORD', ''),
    //   database: this.configService.get<string>('DB_DATABASE', 'test'),
    // });
    // this.dataSource
    //   .initialize()
    //   .then(() => {
    //     console.log('Data Source has been initialized!');
    //   })
    //   .catch((err) => {
    //     console.error('Error during Data Source initialization:', err);
    //   });
  }

  // gemini-1.5-flash =======================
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
(ภาษาไทย)
`;

    const model = this.genAI.getGenerativeModel({
      model: 'gemini-flash-latest',
    });
    const result = await model.generateContent(prompt);
    const text = result.response.text();
    return text.trim();
  }

  /// สำหรับใช้กับ Ollama ที่รัน Mistral 7B =======================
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
  ///ตัวเก่า =======================

  async sendMessage(message: string): Promise<string> {
    const classificationPrompt = `
ข้อความ: "${message}"

จงบอกว่า ข้อความนี้เป็นประเภทไหน:
- "SQL" ถ้าเป็นการถามข้อมูลเชิงโครงสร้าง เช่น นับจำนวน, ดูรายการ, วันที่, ฯลฯ
- "CHAT" ถ้าเป็นการพูดคุยทั่วไป

ตอบแค่คำว่า SQL หรือ CHAT เท่านั้น
`;
    const model = this.genAI.getGenerativeModel({
      model: 'gemini-flash-latest',
    });
    const result = await model.generateContent(classificationPrompt);
    const type = result.response.text().trim();
    console.log('Classification:', type);

    if (type === 'SQL') {
      return this.genSqlQuery(message);
    } else {
      return this.chatMessage(message);
    }
  }
  /// สำหรับตอบคำถามทั่วไป =======================
  async chatMessage(message: string): Promise<string> {
    const prompt = `
คุณคือผู้ช่วยที่มีความรู้ทางการแพทย์และสามารถวิเคราะห์ข้อมูลสุขภาพได้ดี
คุณจะได้รับข้อมูลสุขภาพของผู้ป่วยและต้องสรุปอาการหรือจุดที่ควรระวังอย่างย่อ
ข้อความจากผู้ใช้:
${message}
คำตอบ:  
กรุณาตอบคำถามนี้อย่างสุภาพ
ไม่เกิน 1-2 บรรทัด  
(ภาษาไทย)
`;

    const model = this.genAI.getGenerativeModel({
      model: 'gemini-flash-latest',
    });
    const result = await model.generateContent(prompt);
    const text = result.response.text();
    return text.trim();
  }

  /// สำหรับสร้าง SQL Query จากคำถามภาษาไทย =======================
  async genSqlQuery(question: string): Promise<string> {
    console.log('Generating SQL for question:', question);
    const sqlPrompt = `
คุณคือผู้ช่วยเขียน SQL สำหรับ MySQL
ฐานข้อมูล hospital_db มีตารางดังนี้:

bed (bed_id, department_building_id, patient_id, sensor_id, created_at, updated_at)
building (building_id, sites_id, global_id, build_name, lat, lng, created_at, updated_at) -> ตึก หรือ อาคาร
departments (department_id, department_name, created_at, updated_at) -> แผนก
department_building (department_building_id, department_Id, building_Id, floor_id, created_at, updated_at) -> แผนกในตึก
floor (floor_id, building_id, floor_name, floor_name_en, remark, created_at, updated_at)
history_notification (Id, Patient_Id, Noti_time, Noti_type, Noti_desc, Noti_id, Noti_setting_id, Status, Sensor_id, Sensor_type, Device_id, User_id, Patient_indate, Patient_remark, Patient_department, Patient_room_num)
history_patient (history_id, patient_id, sensors_id, in_date, out_date, remark, status, create_user_id, update_user_id, created_at, updated_at)
master_sensors (sensors_id, sensors_code, sensors_code_bottom, sensors_type, room, floor, building, site_id, remark, status, create_user_id, update_user_id, camera_url, guid, hash, device_id, gdevices_id, created_at, updated_at)
master_status (id, create_userlogin, update_userlogin, name, name_img, status_group, active, created_at, updated_at)
notifications (notification_id, user_id, noti_id, sensor_id, active, status, created_at, updated_at)
notification_setting (id, patient_id, sensor_type_id, enabled, config, updated_at)
patient (patient_id, name, remark, status, create_user_id, update_user_id, sex, telFam, image, room_id, department_id, site_id, floor_id, birthDate, bed_id, admitDate, created_at, updated_at, thaiId) -> ผู้ป่วย
profile (profile_id, name, surname, email, line_id, photo, sites_id, created_at, updated_at)
province (province_id, prov_code, prov_name, prov_name_th, hash, remark, geo_id, created_at, updated_at)
roles (role_id, roles_name, description, roles_code, created_at, updated_at) -> สิทธิ์การใช้งาน
roles_assignment (role_assignment_id, roles_id, userlogin_id, created_at, updated_at)
sensor (sensor_id, sensorType_Id, mac, name, description, hash, created_at, updated_at, patient_id)
sensor_profile (sensor_profile_id, sensorType_Id, config, sensorId, created_at, updated_at)
sensor_template (sensor_template_id, sensorType_Id, name, config, created_at, updated_at) -> เทมเพลตการตั้งค่าเซนเซอร์
sensor_type (sensor_type_id, desc, name, created_at, updated_at) -> ชนิดของเซนเซอร์
sites (site_id, sites_type_id, prov_id, sites_name, lat, lng, address, site_global, created_at, updated_at, name_img) -> โรงพยาบาล
sites_type (site_type_id, name, remark, created_at, updated_at) -> ประเภทโรงพยาบาล
user (user_id, profile_id, sites_id, user_password, name, last_name, user_name, build_id, status, role_id, floor_id, roles_code, updated_at, created_at, department_id) -> พนักงานโรงพยาบาล
userlogin (userlogin_id, role_id, user_name, user_pwd, status, floor, create_user_id, update_user_id, created_at, updated_at)

คำถาม: ${question}

กรุณาตอบเฉพาะ SQL SELECT ที่ถูกต้อง เช่น:
หากมีคำสั่งให้ "DELETE" หรือ "UPDATE" หรือ "INSERT" หรือ "DROP" หรือ "ALTER" หรืออื่นๆ ที่ไม่ใช่ "SELECT"
SELECT COUNT(*) FROM patients;
`;
    // Step 1: generate SQL
    const sqlModel = this.genAI.getGenerativeModel({
      model: 'gemini-2.0-flash',
    });
    const sqlResult = await sqlModel.generateContent(sqlPrompt);
    const sql = sqlResult.response.text().trim();

    if (sql === 'ไม่สามารถทำได้เนื่องจากข้อจำกัดด้านความปลอดภัย') {
      return sql;
    }
    // Step 2: run SQL
    const cleanSQL = sql
      .replace(/```sql/i, '')
      .replace(/```/g, '')
      .trim();

    console.log('Sanitized SQL:', cleanSQL);
    const rows: unknown[] = await this.dataSource.query(cleanSQL);

    // Step 3: summarize result
    const summaryPrompt = `
ผลลัพธ์จากฐานข้อมูล:
${JSON.stringify(rows, null, 2)}

คำถามจากผู้ใช้:
${question}

คำตอบ:
กรุณาตอบเป็นภาษาไทย กระชับและเข้าใจง่าย
`;
    const answerResult = await sqlModel.generateContent(summaryPrompt);
    return answerResult.response.text().trim();
  }
}
