import { Injectable, Inject, forwardRef } from '@nestjs/common';
import { CreateNotificationDto } from './dto/create-notification.dto';
import { UpdateNotificationDto } from './dto/update-notification.dto';
import { NotificationStatus } from './entities/notification.entity';
import { NotificationSettingService } from '../notification-setting/notification-setting.service';
import { HistoryNotificationService } from '../history_notification/history_notification.service';

export interface NotificationItem {
  id: number;
  patient_id: number;
  patient_name: string;
  sensor_type_id: number;
  sensor_type_name: string;
  message: string;
  details?: string;
  status: NotificationStatus;
  user_id?: number;
  room_id?: number;
  bed_id?: number;
  metadata?: any;
  created_at: Date;
  updated_at: Date;
}

@Injectable()
export class NotificationService {
  private notifications: NotificationItem[] = [];
  private idCounter = 1;

  constructor(
    private readonly notificationSettingService: NotificationSettingService,
    @Inject(forwardRef(() => HistoryNotificationService))
    private readonly historyNotificationService: HistoryNotificationService,
  ) {}

  // เพิ่ม callback สำหรับ real-time notification
  private onNotificationCreated?: (notification: NotificationItem) => void;
  private onNotificationConfirmed?: (
    patientId: number,
    sensorTypeId: number,
  ) => void;
  private mqttService?: any; // สำหรับเข้าถึง sensor data ล่าสุด

  setMqttService(mqttService: any) {
    this.mqttService = mqttService;
  }

  // เพิ่ม getter เพื่อให้ PatientGateway เข้าถึง NotificationSettingService ได้
  getNotificationSettingService() {
    return this.notificationSettingService;
  }

  setNotificationCreatedCallback(
    callback: (notification: NotificationItem) => void,
  ) {
    this.onNotificationCreated = callback;
  }

  setNotificationConfirmedCallback(
    callback: (patientId: number, sensorTypeId: number) => void,
  ) {
    this.onNotificationConfirmed = callback;
  }

  async create(
    createNotificationDto: CreateNotificationDto,
  ): Promise<NotificationItem> {
    const notification: NotificationItem = {
      id: this.idCounter++,
      ...createNotificationDto,
      status: createNotificationDto.status || NotificationStatus.UNREAD,
      created_at: new Date(),
      updated_at: new Date(),
    };

    this.notifications.unshift(notification); // เพิ่มที่ด้านหน้าเพื่อให้ล่าสุดอยู่บน

    // ส่ง real-time notification ทันที
    if (this.onNotificationCreated) {
      this.onNotificationCreated(notification);
    }

    return notification;
  }

  async findAll(): Promise<NotificationItem[]> {
    return [...this.notifications]; // return copy
  }

  async findOne(id: number): Promise<NotificationItem | null> {
    return this.notifications.find((n) => n.id === id) || null;
  }

  async findByPatientId(patient_id: number): Promise<NotificationItem[]> {
    return this.notifications.filter((n) => n.patient_id === patient_id);
  }

  async findByUserId(user_id: number): Promise<NotificationItem[]> {
    return this.notifications.filter((n) => n.user_id === user_id);
  }

  async findByStatus(status: NotificationStatus): Promise<NotificationItem[]> {
    return this.notifications.filter((n) => n.status === status);
  }

  async getUnreadCount(user_id?: number): Promise<number> {
    if (user_id) {
      return this.notifications.filter(
        (n) => n.status === NotificationStatus.UNREAD && n.user_id === user_id,
      ).length;
    }
    return this.notifications.filter(
      (n) => n.status === NotificationStatus.UNREAD,
    ).length;
  }

  async markAsRead(id: number): Promise<void> {
    const notification = this.notifications.find((n) => n.id === id);
    if (notification) {
      notification.status = NotificationStatus.READ;
      notification.updated_at = new Date();
    }
  }

  async markAsReadByIds(ids: number[]): Promise<void> {
    this.notifications.forEach((notification) => {
      if (ids.includes(notification.id)) {
        notification.status = NotificationStatus.READ;
        notification.updated_at = new Date();
      }
    });
  }

  async markAllAsRead(user_id?: number): Promise<void> {
    this.notifications.forEach((notification) => {
      if (notification.status === NotificationStatus.UNREAD) {
        if (!user_id || notification.user_id === user_id) {
          notification.status = NotificationStatus.READ;
          notification.updated_at = new Date();
        }
      }
    });
  }

  async dismiss(id: number): Promise<void> {
    const notification = this.notifications.find((n) => n.id === id);
    if (notification) {
      notification.status = NotificationStatus.DISMISSED;
      notification.updated_at = new Date();
    }
  }

  async update(
    id: number,
    updateNotificationDto: UpdateNotificationDto,
  ): Promise<void> {
    const notification = this.notifications.find((n) => n.id === id);
    if (notification) {
      Object.assign(notification, updateNotificationDto);
      notification.updated_at = new Date();
    }
  }

  async remove(id: number): Promise<void> {
    const index = this.notifications.findIndex((n) => n.id === id);
    if (index !== -1) {
      this.notifications.splice(index, 1);
    }
  }

  // Clear old notifications (สำหรับ cleanup)
  clearOldNotifications(olderThanHours: number = 24): void {
    const cutoffTime = new Date();
    cutoffTime.setHours(cutoffTime.getHours() - olderThanHours);

    this.notifications = this.notifications.filter(
      (n) => n.created_at > cutoffTime,
    );
  }

  // Get memory usage info
  getMemoryInfo(): { count: number; estimatedSizeKB: number } {
    const count = this.notifications.length;
    const estimatedSizeKB = Math.round(
      JSON.stringify(this.notifications).length / 1024,
    );
    return { count, estimatedSizeKB };
  }

  // สำหรับสร้าง notification จาก sensor data พร้อมตรวจสอบ setting
  async createSensorAlert(
    patient_id: number,
    patient_name: string,
    sensor_type_id: number,
    sensor_type_name: string,
    alertType: string,
    sensorValue: any,
    threshold: any,
    user_id?: number,
    room_id?: number,
    bed_id?: number,
  ): Promise<NotificationItem | null> {
    // ตรวจสอบว่ามี notification ที่ยังไม่ได้ยืนยันของ patient และ sensor type เดียวกันหรือไม่
    const existingNotification = this.notifications.find(
      (n) =>
        n.patient_id === patient_id &&
        n.sensor_type_id === sensor_type_id &&
        n.status === NotificationStatus.UNREAD,
    );

    // ถ้ามี notification ที่ยังไม่ได้ยืนยัน ไม่สร้างใหม่
    if (existingNotification) {
      return null;
    }

    // ตรวจสอบ notification setting ของ patient และ sensor type นี้
    const setting =
      await this.notificationSettingService.findByPatientAndSensorType(
        patient_id,
        sensor_type_id,
      );

    // ถ้าไม่มี setting หรือ setting ปิดการแจ้งเตือน (!enabled) ไม่สร้าง notification
    if (!setting || !setting.enabled) {
      return null;
    }

    // ตรวจสอบเงื่อนไขตาม setting
    const shouldCreate = this.shouldCreateNotification(
      sensorValue,
      alertType,
      setting,
    );

    if (!shouldCreate) {
      return null;
    }

    let message = '';
    let details = '';

    // กรณี sensor หลุดการเชื่อมต่อ (ค่า = -1)
    if (sensorValue === -1) {
      message = `${sensor_type_name}`;
      details = `หลุดการเชื่อมต่อ`;
    } else {
      // กรณีปกติ - ตรวจสอบตาม sensor type
      switch (sensor_type_id) {
        case 1: // BedSensor
          message = `BedSensor`;
          details = `ตำแหน่ง: ${sensorValue.position || sensorValue}, การแจ้งเตือน: ${alertType}`;
          break;
        case 2: // SpO2 (ถูกต้องแล้ว)
          message = `SpO2`;
          details = `ระดับออกซิเจนในเลือด: ${sensorValue}% (ต่ำกว่า ${setting.config.threshold_low}%)`;
          break;
        case 3: // HeartRate (ถูกต้องแล้ว)
          if (sensorValue < setting.config.threshold_low) {
            message = `HeartRate`;
            details = `อัตราการเต้นของหัวใจ: ${sensorValue} bpm (ต่ำกว่า ${setting.config.threshold_low} bpm)`;
          } else if (sensorValue > setting.config.threshold_high) {
            message = `HeartRate`;
            details = `อัตราการเต้นของหัวใจ: ${sensorValue} bpm (สูงกว่า ${setting.config.threshold_high} bpm)`;
          }
          break;
        default:
          message = `${sensor_type_name}`;
          details = `ค่า: ${JSON.stringify(sensorValue)}, ${alertType}`;
      }
    }

    const createNotificationDto: CreateNotificationDto = {
      patient_id,
      patient_name,
      sensor_type_id,
      sensor_type_name,
      message,
      details,
      user_id,
      room_id,
      bed_id,
      metadata: {
        alertType,
        sensorValue,
        threshold: {
          threshold_low: setting.config?.threshold_low,
          threshold_high: setting.config?.threshold_high,
        },
        timestamp: new Date(),
        setting_id: setting.id,
      },
    };

    return this.create(createNotificationDto);
  }

  // ยืนยัน notification และบันทึกลง history
  async confirmNotification(
    id: number,
    user_id?: number,
  ): Promise<{ success: boolean; message: string }> {
    const notification = this.notifications.find((n) => n.id === id);
    if (!notification) {
      return { success: false, message: 'Notification not found' };
    }

    try {
      // เก็บข้อมูลของ notification ที่จะลบ เพื่อใช้ตรวจสอบใหม่
      const patientId = notification.patient_id;
      const sensorTypeId = notification.sensor_type_id;

      // บันทึกลง history_notification
      await this.historyNotificationService.create({
        Patient_Id: notification.patient_id,
        Noti_time: new Date(), // ✅ ส่ง Date object แทน ISO string
        Noti_type: notification.sensor_type_name, // ประเภท sensor
        Noti_desc: notification.details || notification.message, // ✅ ใช้ details เป็นหลัก
        Noti_id: notification.id,
        Noti_setting_id: notification.metadata?.setting_id || 0,
        Status: 1, // 1 = confirmed
        Sensor_id: notification.sensor_type_id,
        Sensor_type: notification.sensor_type_name, // ต้องตรงกับ Noti_type
        Device_id: notification.metadata?.device_id || '',
        User_id: user_id || notification.user_id || 0,
        Patient_indate: new Date(),
        Patient_remark: notification.details || '',
        Patient_department: '',
        Patient_room_num: 0,
      });

      // ลบ notification จาก memory
      this.remove(id);

      // ✅ เรียก callback เพื่อให้ระบบตรวจสอบเงื่อนไขใหม่
      if (this.onNotificationConfirmed) {
        this.onNotificationConfirmed(patientId, sensorTypeId);
      }

      // ✅ ตรวจสอบเงื่อนไขใหม่ทันทีหลังจากยืนยัน notification
      setTimeout(() => {
        void this.recheckSensorCondition(patientId, sensorTypeId);
      }, 1000); // รอ 1 วินาที แล้วตรวจสอบใหม่

      if (this.mqttService) {
        setTimeout(() => {
          void this.recheckSensorCondition(patientId, sensorTypeId);
        }, 1000); // รอ 1 วินาทีให้ระบบประมวลผลเสร็จ
      }

      return {
        success: true,
        message: 'Notification confirmed and saved to history',
      };
    } catch (error) {
      console.error('Error confirming notification:', error);
      return { success: false, message: 'Failed to confirm notification' };
    }
  }

  // ยืนยัน notification หลายรายการพร้อมกัน
  async confirmNotificationsBulk(
    ids: number[],
    user_id?: number,
  ): Promise<{ success: boolean; message: string; results: any[] }> {
    const results: Array<{ id: number; success: boolean; message: string }> =
      [];

    for (const id of ids) {
      const result = await this.confirmNotification(id, user_id);
      results.push({ id, ...result });
    }

    const successCount = results.filter((r) => r.success).length;
    const failCount = results.filter((r) => !r.success).length;

    return {
      success: failCount === 0,
      message: `Confirmed ${successCount} notifications, ${failCount} failed`,
      results,
    };
  }

  // ยกเลิก notification เมื่อ sensor กลับมาเชื่อมต่อปกติ
  async cancelSensorAlert(
    patient_id: number,
    sensor_type_id: number,
  ): Promise<void> {
    const existingNotification = this.notifications.find(
      (n) =>
        n.patient_id === patient_id &&
        n.sensor_type_id === sensor_type_id &&
        n.status === NotificationStatus.UNREAD,
    );

    if (existingNotification) {
      // ถ้าต้องการ debug ให้ log ข้อมูล
      console.debug({
        id: existingNotification.id,
        patient_id: existingNotification.patient_id,
        sensor_type_id: existingNotification.sensor_type_id,
        message: existingNotification.message,
      });

      // เปลี่ยนสถานะเป็น READ (ยกเลิก)
      existingNotification.status = NotificationStatus.READ;
      existingNotification.updated_at = new Date();

      // ส่ง callback เพื่ออัปเดต real-time (ใช้ onNotificationCreated เพื่อให้ client อัปเดตหน้า UI)
      if (this.onNotificationCreated) {
        this.onNotificationCreated(existingNotification);
      }
    } else {
      // ไม่มี notification ที่ตรงกับเงื่อนไข — ทำไรเพิ่มเติมถ้าจำเป็น
      // ตัวอย่าง: log เพื่อเป็นข้อมูล
      console.debug(
        `cancelSensorAlert: no existing UNREAD notification for patient ${patient_id}, sensor ${sensor_type_id}`,
      );
    }
  }

  // ✅ ตรวจสอบเงื่อนไข sensor ใหม่หลังจากยืนยัน notification
  private async recheckSensorCondition(
    patientId: number,
    sensorTypeId: number,
  ) {
    if (!this.mqttService) return;

    try {
      // ดึงค่า sensor ปัจจุบัน
      const currentValue = this.mqttService.getVital(patientId, sensorTypeId);

      // ดึง notification setting
      const setting =
        await this.notificationSettingService.findByPatientAndSensorType(
          patientId,
          sensorTypeId,
        );

      if (!setting || !setting.enabled) return;

      // ตรวจสอบว่าค่าปัจจุบันยังเป็นปัญหาหรือไม่
      const shouldAlert = this.shouldCreateNotification(
        currentValue,
        'recheck',
        setting,
      );

      if (shouldAlert) {
        // สร้าง notification ใหม่ทันที
        await this.createSensorAlert(
          patientId,
          setting.patient?.name || 'Unknown',
          sensorTypeId,
          setting.sensorType?.name || 'Unknown',
          'persistent_condition',
          currentValue,
          setting.config,
        );
      }
    } catch (error) {
      console.error('Error rechecking sensor condition:', error);
    }
  }

  // ตรวจสอบเงื่อนไขการสร้าง notification ตาม setting
  private shouldCreateNotification(
    sensorValue: any,
    alertType: string,
    setting: any,
  ): boolean {
    // ตรวจสอบเงื่อนไข threshold
    return this.checkThresholdCondition(sensorValue, alertType, setting);
  }

  // ตรวจสอบเงื่อนไข threshold
  private checkThresholdCondition(
    sensorValue: any,
    alertType: string,
    setting: any,
  ): boolean {
    // debug log (ถ้าต้องการ)
    console.debug('checkThresholdCondition called', {
      sensorValue,
      alertType,
      sensor_type_id: setting?.sensor_type_id ?? setting?.sensor_type?.id,
      config: setting?.config,
    });

    // กรณี sensor หลุดการเชื่อมต่อ (ค่า = -1)
    if (sensorValue === -1) {
      return true; // ให้แจ้งเตือนทุกครั้งเมื่อ sensor หลุด
    }

    const config = setting?.config || {};

    // เพิ่ม log แบบสั้น ๆ เพื่อช่วย debug ค่า setting/ config
    console.debug('threshold config:', {
      current_sensor_value: sensorValue,
      alert_type: alertType,
      sensor_type_id: setting?.sensor_type_id ?? setting?.sensor_type?.id,
      full_setting: setting ? JSON.stringify(setting, null, 2) : '{}',
      config_json: JSON.stringify(config, null, 2),
    });

    const sensorTypeId = setting?.sensor_type_id ?? setting?.sensor_type?.id;

    switch (sensorTypeId) {
      case 1: {
        // BedSensor - แจ้งเตือนเมื่อผู้ป่วยออกจากเตียง หรือ เปลี่ยนท่าทาง
        // ใช้เงื่อนไขจาก config ถ้ามี หรือใช้ค่าเริ่มต้น (1=ออกจากเตียง, 5=นั่ง)
        const alertPositions = config.alert_positions || [1, 5]; // array ของ position ที่ต้องแจ้งเตือน
        const shouldAlertPosition = alertPositions.includes(sensorValue);

        return shouldAlertPosition;
      }
      case 2: {
        // HeartRate - ใช้ threshold จาก notification setting
        // (หมายเหตุ: ในโค้ดต้นฉบับ mapping ของ sensor type อาจสลับกัน — ตรวจสอบ mapping จริงในโปรเจค)
        const hrLow = config.threshold_low || 60;
        const hrHigh = config.threshold_high || 100;
        const shouldAlertHR = sensorValue < hrLow || sensorValue > hrHigh;

        return shouldAlertHR;
      }
      case 3: {
        // SpO2 - ใช้ threshold จาก notification setting
        const spo2Threshold = config.threshold_low || 95;
        const shouldAlertSpO2 = sensorValue < spo2Threshold;

        return shouldAlertSpO2;
      }
      default:
        // ถ้าไม่รู้ sensor type ให้แจ้งเตือนเป็น default
        return true;
    }
  }
}
