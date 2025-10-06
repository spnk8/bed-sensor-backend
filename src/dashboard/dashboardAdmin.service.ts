import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Sensor } from 'src/sensor/entities/sensor.entity';
import { User } from 'src/user/entities/user.entity';
import { Patient } from 'src/patient/entities/patient.entity';
import { HistoryNotification } from 'src/history_notification/entities/history_notification.entity';

function normalizeType(raw: string | null | undefined): string {
  const k = (raw ?? '').trim().toLowerCase();
  if (k === 'spo2' || k === 'sp02' || k === 'spo₂') return 'SpO2';
  if (k === 'bedsensor' || k === 'bed') return 'BedSensor';
  if (k === 'heartrate' || k === 'hr' || k === 'heart rate') return 'HeartRate';
  if (!k) return 'Unknown';
  // default: Capitalize first letter
  return raw![0].toUpperCase() + raw!.slice(1);
}

@Injectable()
export class AdminDashboardService {
  constructor(
    @InjectRepository(Sensor)
    private readonly sensorRepo: Repository<Sensor>,
    @InjectRepository(User)
    private readonly userRepo: Repository<User>,
    @InjectRepository(HistoryNotification)
    private readonly hnRepo: Repository<HistoryNotification>,
    @InjectRepository(Patient)
    private readonly patientRepo: Repository<Patient>,
  ) {}

  async getStats() {
    try {
      const [totalSensors, sensorsOnline, usersCount, patientCount] =
        await Promise.all([
          this.sensorRepo.count(),
          this.sensorRepo
            .createQueryBuilder('s')
            .where('s.bed_id IS NOT NULL')
            .getCount(),
          this.userRepo.count(),
          this.patientRepo.count(),
        ]);

      return {
        patientCount,
        sensorsOnline,
        totalSensors,
        usersCount,
      };
    } catch (e) {
      // กันพังและส่ง 0 แทน
      return {
        patientCount: 0,
        sensorsOnline: 0,
        totalSensors: 0,
        usersCount: 0,
      };
    }
  }

  // ✅ พาย: เซ็นเซอร์ว่าง vs ใช้งานแล้ว
  async getSensorUsagePie() {
    try {
      const row = await this.sensorRepo
        .createQueryBuilder('s')
        .select(
          'SUM(CASE WHEN s.bed_id IS NOT NULL THEN 1 ELSE 0 END)',
          'assigned',
        )
        .addSelect(
          'SUM(CASE WHEN s.bed_id IS NULL THEN 1 ELSE 0 END)',
          'unassigned',
        )
        .getRawOne<{ assigned: string; unassigned: string }>();

      return {
        assigned: Number(row?.assigned ?? 0),
        unassigned: Number(row?.unassigned ?? 0),
      };
    } catch {
      return { assigned: 0, unassigned: 0 };
    }
  }

  async getNotificationsPerDay(days = 7) {
    try {
      const rows = await this.hnRepo
        .createQueryBuilder('h')
        .select("DATE_FORMAT(h.Noti_time, '%Y-%m-%d')", 'd')
        .addSelect('h.Noti_type', 'type')
        .addSelect('COUNT(*)', 'cnt')
        .where('h.Noti_time >= CURDATE() - INTERVAL :days DAY', { days })
        .groupBy('d')
        .addGroupBy('type')
        .orderBy('d', 'ASC')
        .getRawMany<{ d: string; type: string; cnt: string }>();

      const labels: string[] = [];
      for (let i = days; i >= 0; i--) {
        const d = new Date();
        d.setDate(d.getDate() - i);
        labels.push(d.toISOString().slice(0, 10));
      }

      const typesSet = new Set<string>();
      for (const r of rows) typesSet.add(normalizeType(r.type));
      const types = Array.from(typesSet).sort();

      const series: Record<string, number[]> = {};
      for (const t of types) series[t] = Array(labels.length).fill(0);

      const labelIndex = new Map(labels.map((d, i) => [d, i]));
      for (const r of rows) {
        const key = normalizeType(r.type);
        const idx = labelIndex.get(r.d);
        if (idx !== undefined) {
          series[key][idx] = Number(r.cnt ?? 0);
        }
      }

      return { labels, series };
    } catch {
      return { labels: [], series: {} };
    }
  }

  async getNotificationsPerHour(days = 7) {
    try {
      const rows = await this.hnRepo
        .createQueryBuilder('h')
        .select("DATE_FORMAT(h.Noti_time, '%Y-%m-%d %H:00')", 'hr')
        .addSelect('h.Noti_type', 'type')
        .addSelect('COUNT(*)', 'cnt')
        .where('h.Noti_time >= CURDATE() - INTERVAL :days DAY', { days })
        .groupBy('hr')
        .addGroupBy('type')
        .orderBy('hr', 'ASC')
        .getRawMany<{ hr: string; type: string; cnt: string }>();

      // — labels: ชั่วโมงที่มีข้อมูลจริง เรียงเวลา
      const labels = Array.from(new Set(rows.map((r) => r.hr))).sort();

      // — types: ชนิดหลัง normalize
      const types = Array.from(
        new Set(rows.map((r) => normalizeType(r.type))),
      ).sort();

      // — เตรียม series เติม 0 ให้ครบทุกชั่วโมง
      const series: Record<string, number[]> = {};
      for (const t of types) series[t] = Array(labels.length).fill(0);

      // — map index เพื่ออัดค่าถูกช่อง
      const labelIndex = new Map(labels.map((l, i) => [l, i]));
      for (const r of rows) {
        const idx = labelIndex.get(r.hr);
        if (idx !== undefined) {
          const key = normalizeType(r.type);
          series[key][idx] = Number(r.cnt ?? 0);
        }
      }

      return { labels, series };
    } catch {
      return { labels: [], series: {} };
    }
  }
}
