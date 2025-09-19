import {
  WebSocketGateway,
  WebSocketServer,
  OnGatewayInit,
  SubscribeMessage,
  MessageBody,
} from '@nestjs/websockets';
import { Server } from 'socket.io';
import { Injectable } from '@nestjs/common';
import { PatientService } from './patient.service';
import { MqttService } from '../mqtt/mqtt.service';
import { NotificationService } from '../notification/notification.service';

@WebSocketGateway({ cors: { origin: '*', credentials: false } })
@Injectable()
export class PatientGateway implements OnGatewayInit {
  @WebSocketServer() server!: Server;
  private lastVitalsState = new Map<
    number,
    { position: number; oxygen: number; heartRate: number }
  >();
  private isInitializing = true; // Flag เพื่อติดตามการเริ่มต้นระบบ

  constructor(
    private readonly pSvc: PatientService,
    private readonly mqtt: MqttService,
    private readonly notificationService: NotificationService,
  ) {
    // ✅ ตั้งค่า MQTT service ใน NotificationService เพื่อให้สามารถตรวจสอบ sensor ได้
    this.notificationService.setMqttService(this.mqtt);
  }

  async afterInit() {
    const ps = await this.pSvc.getAllPatient();

    const init = ps.map((p) => ({
      id: p.patient_id,
      status: p.status,
      position: this.mqtt.getVital(p.patient_id, 1),  // BedSensor
      heartRate: this.mqtt.getVital(p.patient_id, 2), // HeartRate 
      oxygen: this.mqtt.getVital(p.patient_id, 3),    // SpO2
    }));

    // Send initial data with the event name that frontend expects
    this.server.emit('patientVitalsUpdate', init);

    // ตั้งค่า lastVitalsState ให้เป็นค่าที่แตกต่างจาก -1 เพื่อให้ตรวจจับการ disconnect ได้
    for (const patient of ps) {
      this.lastVitalsState.set(patient.patient_id, {
        position: 999,  // ค่าที่ไม่ใช่ -1 เพื่อให้ตรวจจับ connection_lost ได้
        heartRate: 999, // HeartRate (sensor_type_id = 2)
        oxygen: 999,    // SpO2 (sensor_type_id = 3)
      });
    }

    // ตั้งค่า flag ว่าระบบเริ่มต้นเสร็จแล้ว
    this.isInitializing = false;

    // รัน updateAllVitals ครั้งแรกหลังจากตั้งค่า flag แล้ว
    await this.updateAllVitals();

    // Handle real-time updates and send complete patient vitals array
    this.mqtt.onUpdate(() => {
      void this.updateAllVitals();
    });
  }

  private async updateAllVitals() {
    const patients = await this.pSvc.getAllPatient();
    const updatedVitals = patients.map((p) => ({
      id: p.patient_id,
      status: p.status,
      position: this.mqtt.getVital(p.patient_id, 1),  // BedSensor
      heartRate: this.mqtt.getVital(p.patient_id, 2), // HeartRate 
      oxygen: this.mqtt.getVital(p.patient_id, 3),    // SpO2
    }));

    // ตรวจสอบและสร้าง notification เฉพาะเมื่อค่าเปลี่ยนแปลง
    for (const patient of patients) {
      const pid = patient.patient_id;
      const patientName = patient.name;
      const roomId = patient.room_id;
      const bedId = patient.bed?.bed_id; // ใช้ relationship กับ bed

      const currentVitals = {
        position: this.mqtt.getVital(pid, 1),  // BedSensor
        heartRate: this.mqtt.getVital(pid, 2), // HeartRate 
        oxygen: this.mqtt.getVital(pid, 3),    // SpO2
      };

      const lastVitals = this.lastVitalsState.get(pid);

      // ข้ามการสร้าง notification ในครั้งแรกเมื่อระบบเริ่มต้น
      if (!this.isInitializing) {
        // ตรวจสอบ BedSensor (sensor_type_id = 1) แยกกัน
        if (!lastVitals || lastVitals.position !== currentVitals.position) {
          if (
            currentVitals.position === -1 &&
            (!lastVitals || lastVitals.position !== -1)
          ) {
            void this.notificationService.createSensorAlert(
              pid,
              patientName,
              1,
              'BedSensor',
              'connection_lost',
              -1,
              null,
              undefined,
              roomId,
              bedId,
            );
          } else if (
            currentVitals.position !== -1 &&
            lastVitals &&
            lastVitals.position === -1
          ) {
            // ยกเลิก notification เมื่อ BedSensor กลับมาเชื่อมต่อ
            void this.notificationService.cancelSensorAlert(pid, 1);
          }
        }

        // ตรวจสอบ SpO2 (sensor_type_id = 3) แยกกัน
        if (!lastVitals || lastVitals.oxygen !== currentVitals.oxygen) {
          if (
            currentVitals.oxygen === -1 &&
            (!lastVitals || lastVitals.oxygen !== -1)
          ) {
            void this.notificationService.createSensorAlert(
              pid,
              patientName,
              3,
              'SpO2',
              'connection_lost',
              -1,
              null,
              undefined,
              roomId,
              bedId,
            );
          } else if (
            currentVitals.oxygen !== -1 &&
            lastVitals &&
            lastVitals.oxygen === -1
          ) {
            // ยกเลิก notification เมื่อ SpO2 กลับมาเชื่อมต่อ
            void this.notificationService.cancelSensorAlert(pid, 3);
          } else if (
            currentVitals.oxygen !== -1 &&
            currentVitals.oxygen >= 95 &&
            lastVitals &&
            lastVitals.oxygen < 95
          ) {
            // ยกเลิก notification เมื่อ SpO2 กลับมาปกติ
            void this.notificationService.cancelSensorAlert(pid, 3);
          } else if (currentVitals.oxygen !== -1 && currentVitals.oxygen < 95) {
            void this.notificationService.createSensorAlert(
              pid,
              patientName,
              3,
              'SpO2',
              'low_oxygen',
              currentVitals.oxygen,
              { threshold_low: 95 },
              undefined,
              roomId,
              bedId,
            );
          }
        }

        // ตรวจสอบ HeartRate (sensor_type_id = 2) แยกกัน
        if (!lastVitals || lastVitals.heartRate !== currentVitals.heartRate) {
          if (
            currentVitals.heartRate === -1 &&
            (!lastVitals || lastVitals.heartRate !== -1)
          ) {
            void this.notificationService.createSensorAlert(
              pid,
              patientName,
              2,
              'HeartRate',
              'connection_lost',
              -1,
              null,
              undefined,
              roomId,
              bedId,
            );
          } else if (
            currentVitals.heartRate !== -1 &&
            lastVitals &&
            lastVitals.heartRate === -1
          ) {
            // ยกเลิก notification เมื่อ HeartRate กลับมาเชื่อมต่อ
            void this.notificationService.cancelSensorAlert(pid, 2);
          } else if (
            currentVitals.heartRate !== -1 &&
            currentVitals.heartRate >= 60 &&
            currentVitals.heartRate <= 100 &&
            lastVitals &&
            (lastVitals.heartRate < 60 || lastVitals.heartRate > 100)
          ) {
            // ยกเลิก notification เมื่อ HeartRate กลับมาปกติ
            void this.notificationService.cancelSensorAlert(pid, 2);
          } else if (
            currentVitals.heartRate !== -1 &&
            (currentVitals.heartRate < 60 || currentVitals.heartRate > 100)
          ) {
            const alertType =
              currentVitals.heartRate < 60 ? 'low_heartrate' : 'high_heartrate';
            void this.notificationService.createSensorAlert(
              pid,
              patientName,
              2,
              'HeartRate',
              alertType,
              currentVitals.heartRate,
              { threshold_low: 60, threshold_high: 100 },
              undefined,
              roomId,
              bedId,
            );
          }
        }
      }

      // บันทึกสถานะปัจจุบัน
      this.lastVitalsState.set(pid, currentVitals);
    }

    this.server.emit('patientVitalsUpdate', updatedVitals);
  }

  // ✅ ฟังก์ชันตรวจสอบเงื่อนไขใหม่หลังจากยืนยัน notification
  private async recheckPatientCondition(
    patientId: number,
    sensorTypeId: number,
  ) {
    const patients = await this.pSvc.getAllPatient();
    const patient = patients.find((p) => p.patient_id === patientId);

    if (!patient) return;

    const currentVitals = {
      position: this.mqtt.getVital(patientId, 1),  // BedSensor
      heartRate: this.mqtt.getVital(patientId, 2), // HeartRate 
      oxygen: this.mqtt.getVital(patientId, 3),    // SpO2
    };

    const patientName = patient.name;
    const roomId = patient.room_id;
    const bedId = patient.bed?.bed_id; // ใช้ relationship กับ bed

    // ตรวจสอบเฉพาะ sensor type ที่ยืนยันไป
    switch (sensorTypeId) {
      case 1: // BedSensor
        if (currentVitals.position === -1) {
          void this.notificationService.createSensorAlert(
            patientId,
            patientName,
            1,
            'BedSensor',
            'connection_lost',
            -1,
            null,
            undefined,
            roomId,
            bedId,
          );
        }
        break;

      case 2: // HeartRate
        if (currentVitals.heartRate === -1) {
          void this.notificationService.createSensorAlert(
            patientId,
            patientName,
            2,
            'HeartRate',
            'connection_lost',
            -1,
            null,
            undefined,
            roomId,
            bedId,
          );
        } else if (
          currentVitals.heartRate < 60 ||
          currentVitals.heartRate > 100
        ) {
          const alertType =
            currentVitals.heartRate < 60 ? 'low_heartrate' : 'high_heartrate';
          void this.notificationService.createSensorAlert(
            patientId,
            patientName,
            2,
            'HeartRate',
            alertType,
            currentVitals.heartRate,
            { threshold_low: 60, threshold_high: 100 },
            undefined,
            roomId,
            bedId,
          );
        }
        break;

      case 3: // SpO2
        if (currentVitals.oxygen === -1) {
          void this.notificationService.createSensorAlert(
            patientId,
            patientName,
            3,
            'SpO2',
            'connection_lost',
            -1,
            null,
            undefined,
            roomId,
            bedId,
          );
        } else if (currentVitals.oxygen !== -1 && currentVitals.oxygen < 95) {
          void this.notificationService.createSensorAlert(
            patientId,
            patientName,
            3,
            'SpO2',
            'low_oxygen',
            currentVitals.oxygen,
            { threshold_low: 95 },
            undefined,
            roomId,
            bedId,
          );
        }
        break;
    }
  }

  // ✅ WebSocket handler สำหรับการตรวจสอบเงื่อนไขใหม่หลังยืนยัน notification
  @SubscribeMessage('recheckSensorCondition')
  async handleRecheckSensorCondition(
    @MessageBody() data: { patient_id: number; sensor_type_id: number },
  ) {
    await this.recheckPatientCondition(data.patient_id, data.sensor_type_id);
  }
}
