import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { User } from 'src/user/entities/user.entity';
import { Patient } from 'src/patient/entities/patient.entity';
import { Bed } from 'src/bed/entities/bed.entity';
import { NotificationHistory } from 'src/bed/entities/notification-history.entity';
import { HistoryNotification } from 'src/history_notification/entities/history_notification.entity';
interface AdmitTrend {
  date: string;
  cnt: number;
}

@Injectable()
export class DashboardService {
  constructor(
    @InjectRepository(User)
    private userRepo: Repository<User>,
    @InjectRepository(Patient)
    private patientRepo: Repository<Patient>,
    @InjectRepository(Bed)
    private bedRepo: Repository<Bed>,
    @InjectRepository(NotificationHistory)
    private notificationRepo: Repository<NotificationHistory>,
    @InjectRepository(HistoryNotification)
    private hnRepo: Repository<HistoryNotification>,
  ) {}

  // ✅ ดึงค่ารวมสถิติ
  async getStats(username: string) {
    try {
      const user = await this.userRepo.findOne({
        where: { user_name: username },
      });
      if (!user)
        return {
          patientCount: 0,
          availableBeds: 0,
          totalBeds: 0,
          notifications: 0,
          completedPatients: 0,
        };

      const siteId = user.site_id;

      // จำนวนผู้ป่วย
      const patientCount = await this.patientRepo.count({
        where: { status: 1, site_id: siteId },
      });

      // จำนวนเตียงทั้งหมด
      const totalBeds = await this.bedRepo
        .createQueryBuilder('b')
        .leftJoin('b.departmentBuilding', 'db')
        .leftJoin('db.building', 'bb')
        .where('bb.site_id = :siteId', { siteId })
        .getCount();

      // จำนวนเตียงที่ถูกใช้งาน
      const occupiedBeds = await this.bedRepo
        .createQueryBuilder('b')
        .leftJoin('b.departmentBuilding', 'db')
        .leftJoin('db.building', 'bb')
        .where('bb.site_id = :siteId', { siteId })
        .andWhere('b.patient_id IS NOT NULL')
        .getCount();

      // จำนวน notification
      const notifications = await this.notificationRepo.count();

      // จำนวนผู้ป่วยที่ออกแล้ว
      const completedPatients = await this.patientRepo.count({
        where: { status: Not(1), site_id: siteId },
      });

      return {
        patientCount,
        availableBeds: totalBeds - occupiedBeds,
        totalBeds,
        notifications,
        completedPatients,
      };
    } catch (err) {
      console.error('getStats error', err);
      return {
        patientCount: 0,
        availableBeds: 0,
        totalBeds: 0,
        notifications: 0,
        completedPatients: 0,
      };
    }
  }

  // ✅ Pie Chart: gender
  async getGenderChart(username: string) {
    try {
      const user = await this.userRepo.findOne({
        where: { user_name: username },
      });
      if (!user) return [];

      const result = await this.patientRepo
        .createQueryBuilder('p')
        .select(
          `CASE
            WHEN p.sex = 'M' THEN 'ชาย'
            WHEN p.sex = 'F' THEN 'หญิง'
            ELSE 'ไม่ระบุ'
            END`,
          'gender_label',
        )
        .addSelect('CAST(COUNT(*) AS UNSIGNED)', 'patient') // <-- แปลงเป็น number
        .where('p.status = 1')
        .andWhere('p.site_id = :siteId', { siteId: user.site_id })
        .andWhere('p.department_id = :deptId', { deptId: user.department_id })
        .groupBy('gender_label')
        .orderBy('patient', 'DESC')
        .getRawMany();

      return result.map((r) => ({
        gender_label: r.gender_label,
        patient: Number(r.patient), // <-- แปลงเป็น number
      }));
    } catch (err) {
      console.error('getGenderChart error', err);
      return [];
    }
  }

  // ✅ Bar Chart: age groups
  async getAgeGroups(username: string) {
    const user = await this.userRepo.findOne({
      where: { user_name: username },
    });
    if (!user) return [];

    const siteId = user.site_id;

    const result = await this.patientRepo
      .createQueryBuilder('p')
      .select('d.department_name', 'department_name')
      .addSelect(
        `
      CASE
        WHEN TIMESTAMPDIFF(YEAR, p.birthDate, CURDATE()) IS NULL THEN 'ไม่ทราบ'
        WHEN TIMESTAMPDIFF(YEAR, p.birthDate, CURDATE()) BETWEEN 0 AND 17 THEN '0-17'
        WHEN TIMESTAMPDIFF(YEAR, p.birthDate, CURDATE()) BETWEEN 18 AND 29 THEN '18-29'
        WHEN TIMESTAMPDIFF(YEAR, p.birthDate, CURDATE()) BETWEEN 30 AND 44 THEN '30-44'
        WHEN TIMESTAMPDIFF(YEAR, p.birthDate, CURDATE()) BETWEEN 45 AND 59 THEN '45-59'
        WHEN TIMESTAMPDIFF(YEAR, p.birthDate, CURDATE()) BETWEEN 60 AND 74 THEN '60-74'
        ELSE '75+'
      END
      `,
        'age_band',
      )
      .addSelect('COUNT(*)', 'patients')
      .innerJoin('p.department', 'd') // ✅ ใช้ relation จาก Entity โดยตรง
      .where('p.status = :status', { status: 1 })
      .andWhere('p.site_id = :siteId', { siteId })
      .groupBy('d.department_name')
      .addGroupBy('age_band')
      .orderBy('d.department_name')
      .addOrderBy(
        `FIELD(age_band,'0-17','18-29','30-44','45-59','60-74','75+','ไม่ทราบ')`,
      )
      .getRawMany();

    return result;
  }

  // ✅ Line Chart: admit trend
  async getAdmitTrend(username: string, days = 30): Promise<AdmitTrend[]> {
    try {
      const user = await this.userRepo.findOne({
        where: { user_name: username },
      });
      if (!user) return [];

      // 1. สร้าง array ของวันที่
      const dateList: string[] = [];
      for (let i = days; i >= 0; i--) {
        const d = new Date();
        d.setDate(d.getDate() - i);
        dateList.push(d.toISOString().slice(0, 10)); // yyyy-mm-dd
      }

      // 2. Query actual admits
      const rawAdmits = await this.hnRepo
        .createQueryBuilder('hn')
        .select('DATE(hn.Patient_indate)', 'date')
        .addSelect('COUNT(*)', 'cnt')
        .innerJoin(Patient, 'p', 'p.patient_id = hn.Patient_Id')
        .where('hn.Patient_indate IS NOT NULL')
        .andWhere('hn.Patient_indate >= CURDATE() - INTERVAL :days DAY', {
          days,
        })
        .andWhere('hn.Patient_indate < CURDATE() + INTERVAL 1 DAY')
        .andWhere('p.site_id = :siteId', { siteId: user.site_id })
        .andWhere('p.department_id = :deptId', { deptId: user.department_id })
        .groupBy('DATE(hn.Patient_indate)')
        .orderBy('DATE(hn.Patient_indate)', 'ASC')
        .getRawMany<{ date: string; cnt: string }>();

      // 3. แปลงวันที่ให้เป็น yyyy-mm-dd เพื่อ map
      const formatDateToYMD = (d: string | Date) => {
        const date = new Date(d);
        return date.toISOString().slice(0, 10);
      };

      // 4. Map admits for quick lookup
      const admitMap = new Map(
        rawAdmits.map((a) => [formatDateToYMD(a.date), Number(a.cnt)]),
      );

      // 5. Map all dates to AdmitTrend
      const result: AdmitTrend[] = dateList.map((d) => ({
        date: d,
        cnt: admitMap.get(d) ?? 0,
      }));

      return result;
    } catch (err: unknown) {
      if (err instanceof Error) {
        console.error('getAdmitTrend error', err.message);
      } else {
        console.error('getAdmitTrend error', err);
      }
      return [];
    }
  }
}
