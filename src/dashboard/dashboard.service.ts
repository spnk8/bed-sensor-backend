import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not, DataSource } from 'typeorm';
import { User } from 'src/user/entities/user.entity';
import { Patient } from 'src/patient/entities/patient.entity';
import { Bed } from 'src/bed/entities/bed.entity';
import { NotificationHistory } from 'src/bed/entities/notification-history.entity';
import { HistoryNotification } from 'src/history_notification/entities/history_notification.entity';
interface NotificationAlertTrend {
  alert_date: string;
  bed_name: string;
  top_sensor: string;
  top_sensor_alerts: number;
  total_alerts: number;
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
    private dataSource: DataSource,
  ) {}

  async getStats(username: string, siteWide = false) {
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

    // --- Patient Count ---
    const patientWhere: any = { status: 1 };

    if (siteWide) {
      patientWhere.site_id = user.site_id;
    } else {
      patientWhere.department_id = user.department_id;
      patientWhere.floor_id = user.floor_id;
    }

    const patientCount = await this.patientRepo.count({
      where: patientWhere,
    });

    // --- Total Beds ---
    const totalBedsQuery = this.bedRepo
      .createQueryBuilder('b')
      .leftJoin('b.departmentBuilding', 'db')
      .leftJoin('db.building', 'bb')
      .where('bb.site_id = :siteId', { siteId });

    if (!siteWide) {
      totalBedsQuery
        .andWhere('db.floor_id = :floorId', { floorId: user.floor_id })
        .andWhere('db.department_id = :deptId', { deptId: user.department_id });
    }

    const totalBeds = await totalBedsQuery.getCount();

    // --- Occupied Beds ---
    const occupiedBedsQuery = this.bedRepo
      .createQueryBuilder('b')
      .leftJoin('b.departmentBuilding', 'db')
      .leftJoin('db.building', 'bb')
      .where('bb.site_id = :siteId', { siteId })
      .andWhere('b.patient_id IS NOT NULL');

    if (!siteWide) {
      occupiedBedsQuery
        .andWhere('db.floor_id = :floorId', { floorId: user.floor_id })
        .andWhere('db.department_id = :deptId', { deptId: user.department_id });
    }

    const occupiedBeds = await occupiedBedsQuery.getCount();

    // --- Notifications ---
    const notificationsCount = await this.hnRepo
      .createQueryBuilder('h')
      .where('h.user_id = :userId', { userId: user.id })
      .getCount();

    // --- Completed Patients ---
    const completedWhere: any = { status: Not(1) };
    if (!siteWide) {
      completedWhere.department_id = user.department_id;
      completedWhere.floor_id = user.floor_id;
    }
    const completedPatients = await this.patientRepo.count({
      where: completedWhere,
    });

    return {
      patientCount,
      availableBeds: totalBeds - occupiedBeds,
      totalBeds,
      notifications: notificationsCount,
      completedPatients,
    };
  }

  async getGenderChart(username: string, siteWide = false) {
    const user = await this.userRepo.findOne({
      where: { user_name: username },
    });
    if (!user) return [];

    const query = this.patientRepo
      .createQueryBuilder('p')
      .select(
        `CASE
      WHEN p.sex = 'M' THEN 'ชาย'
      WHEN p.sex = 'F' THEN 'หญิง'
      ELSE 'ไม่ระบุ'
    END`,
        'gender_label',
      )
      .addSelect('COUNT(*)', 'patient')
      .where('p.status = 1');

    if (!siteWide) {
      query
        .andWhere('p.department_id = :deptId', { deptId: user.department_id })
        .andWhere('p.floor_id = :floorId', { floorId: user.floor_id });
    } else {
      query.andWhere('p.site_id = :siteId', { siteId: user.site_id });
    }

    query.groupBy('gender_label');

    const result = await query.getRawMany();
    return result.map((r) => ({
      gender_label: r.gender_label,
      patient: Number(r.patient),
    }));
  }

  async getAgeGroups(username: string, siteWide = false) {
    const user = await this.userRepo.findOne({
      where: { user_name: username },
    });
    if (!user) return [];

    const query = this.patientRepo.createQueryBuilder('p');

    query.select([]);

    if (!siteWide) {
      query
        .innerJoin('p.department', 'd')
        .addSelect('d.department_name', 'department_name')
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
        .where('p.status = 1')
        .andWhere('p.department_id = :deptId', { deptId: user.department_id })
        .andWhere('p.floor_id = :floorId', { floorId: user.floor_id })
        .groupBy('d.department_name')
        .addGroupBy('age_band');
    } else {
      query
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
        .where('p.status = 1')
        .andWhere('p.site_id = :siteId', { siteId: user.site_id })
        .groupBy('age_band');
    }

    return query.getRawMany();
  }

  async getAdmitTrend(
    username: string,
    days = 30,
    siteMode = false,
  ): Promise<{ date: string; cnt: number }[]> {
    const params = [days, username, days];

    const query = `
  WITH RECURSIVE dates AS (
    SELECT CAST(CURDATE() - INTERVAL ? DAY AS DATE) AS d
    UNION ALL
    SELECT d + INTERVAL 1 DAY FROM dates WHERE d < CURDATE()
  ),
  in_daily AS (
    SELECT DATE(hp.in_date) AS d, COUNT(*) AS cnt
    FROM history_patient hp
    JOIN patient p ON p.patient_id = hp.patient_id
    JOIN bed b ON b.bed_id = p.bed_id
    JOIN department_building db ON db.department_building_id = b.department_building_id
    JOIN \`user\` u ON u.user_name = ?
    JOIN building bl ON bl.building_id = db.building_id
    WHERE hp.in_date >= CURDATE() - INTERVAL ? DAY
      AND hp.in_date < CURDATE() + INTERVAL 1 DAY
      ${
        siteMode
          ? `AND bl.site_id = u.site_id`
          : `AND db.department_id = u.department_id 
             AND db.floor_id = u.floor_id 
             AND bl.site_id = u.site_id`
      }
    GROUP BY DATE(hp.in_date)
  )
  SELECT
    d.d AS date,
    COALESCE(i.cnt, 0) AS cnt
  FROM dates d
  LEFT JOIN in_daily i ON i.d = d.d
  ORDER BY d.d;
  `;

    return this.dataSource.query(query, params);
  }

  async getPatientInOutTrend(
    username: string,
    deptBuildingId: number,
    siteMode: boolean,
  ) {
    const params = [username, username, deptBuildingId];

    const query = `
  WITH RECURSIVE dates AS (
    SELECT CAST(CURDATE() - INTERVAL 30 DAY AS DATE) AS d
    UNION ALL
    SELECT d + INTERVAL 1 DAY FROM dates WHERE d < CURDATE()
  ),
  in_daily AS (
    SELECT DATE(hp.in_date) AS d, COUNT(*) AS cnt
    FROM history_patient hp
    JOIN patient p ON p.patient_id = hp.patient_id
    JOIN bed b ON b.bed_id = p.bed_id
    JOIN department_building db ON db.department_building_id = b.department_building_id
    JOIN \`user\` u ON u.user_name = ?
    JOIN building bl ON bl.building_id = db.building_id
    WHERE hp.in_date >= CURDATE() - INTERVAL 30 DAY
      AND hp.in_date < CURDATE() + INTERVAL 1 DAY
      ${
        siteMode
          ? `
            -- ✅ โหมด SiteWide
            AND bl.site_id = u.site_id
          `
          : `
            -- ✅ โหมดเฉพาะแผนก + ตึกของ user
            AND db.department_id = u.department_id
            AND db.floor_id = u.floor_id
            AND bl.site_id = u.site_id
            AND bl.building_id = u.build_id
          `
      }
    GROUP BY DATE(hp.in_date)
  ),
  out_daily AS (
    SELECT DATE(hp.out_date) AS d, COUNT(*) AS cnt
    FROM history_patient hp
    JOIN patient p ON p.patient_id = hp.patient_id
    JOIN bed b ON b.bed_id = p.bed_id
    JOIN department_building db ON db.department_building_id = b.department_building_id
    JOIN \`user\` u ON u.user_name = ?
    JOIN building bl ON bl.building_id = db.building_id
    WHERE hp.out_date >= CURDATE() - INTERVAL 30 DAY
      AND hp.out_date < CURDATE() + INTERVAL 1 DAY
      ${
        siteMode
          ? `
            -- ✅ โหมด SiteWide
            AND bl.site_id = u.site_id
          `
          : `
            -- ✅ โหมดเฉพาะแผนก + ตึกของ user
            AND db.department_id = u.department_id
            AND db.floor_id = u.floor_id
            AND bl.site_id = u.site_id
            AND bl.building_id = u.build_id
          `
      }
    GROUP BY DATE(hp.out_date)
  )
  SELECT
    d.d AS day,
    COALESCE(i.cnt, 0) AS admits,
    COALESCE(o.cnt, 0) AS discharges
  FROM dates d
  LEFT JOIN in_daily i ON i.d = d.d
  LEFT JOIN out_daily o ON o.d = d.d
  ORDER BY d.d;
  `;

    return this.dataSource.query(query, params);
  }

  async getNotificationAlertTrend(username: string, siteMode: boolean) {
    const params = [username];
    const query = `
  WITH daily_alerts AS (
    SELECT
      DATE(hn.Noti_time) AS alert_date,
      b.bed_id,
      hn.Sensor_type,
      COUNT(*) AS alert_count
    FROM history_notification hn
    JOIN bed b ON b.patient_id = hn.Patient_Id
    JOIN department_building db ON db.department_building_id = b.department_building_id
    JOIN building bl ON bl.building_id = db.building_id
    JOIN \`user\` u ON u.user_name = ?
    WHERE hn.Noti_time >= CURDATE() - INTERVAL 30 DAY
      AND hn.Noti_time < CURDATE() + INTERVAL 1 DAY
      ${
        siteMode
          ? `AND bl.site_id = u.site_id`
          : `AND db.department_id = u.department_id
             AND db.floor_id = u.floor_id
             AND bl.site_id = u.site_id`
      }
    GROUP BY DATE(hn.Noti_time), b.bed_id, hn.Sensor_type
  ),
  ranked AS (
    SELECT
      alert_date,
      bed_id,
      Sensor_type,
      alert_count,
      ROW_NUMBER() OVER (PARTITION BY alert_date, bed_id ORDER BY alert_count DESC) AS rn
    FROM daily_alerts
  ),
  summary AS (
    SELECT
      alert_date,
      bed_id,
      SUM(alert_count) AS total_alerts
    FROM daily_alerts
    GROUP BY alert_date, bed_id
  )
  SELECT
    r.alert_date,
    CONCAT('เตียง ', r.bed_id) AS bed_name,
    r.Sensor_type AS top_sensor,
    r.alert_count AS top_sensor_alerts,
    s.total_alerts AS total_alerts
  FROM ranked r
  JOIN summary s ON s.alert_date = r.alert_date AND s.bed_id = r.bed_id
  WHERE r.rn = 1
  ORDER BY r.alert_date, r.bed_id;
  `;
    return this.dataSource.query(query, params);
  }

  async getAvgStayTrend(username: string, siteWide = false) {
    try {
      const result = await this.dataSource.query(
        `
      SELECT 
        DATE_FORMAT(hp.in_date, '%Y-%m') AS month,
        ROUND(AVG(DATEDIFF(hp.out_date, hp.in_date)), 2) AS avg_stay_days
      FROM history_patient hp
      JOIN patient p ON p.patient_id = hp.patient_id
      JOIN departments d ON d.department_id = p.department_id
      JOIN department_building db ON db.department_id = d.department_id
      JOIN building b ON b.building_id = db.building_id
      JOIN sites s ON s.site_id = b.site_id
      JOIN user u ON u.department_id = d.department_id
      WHERE hp.out_date IS NOT NULL
        AND (
          u.user_name = ? 
          OR (? = TRUE AND s.site_id = (
            SELECT s2.site_id
            FROM user u2
            JOIN departments d2 ON d2.department_id = u2.department_id
            JOIN department_building db2 ON db2.department_id = d2.department_id
            JOIN building b2 ON b2.building_id = db2.building_id
            JOIN sites s2 ON s2.site_id = b2.site_id
            WHERE u2.user_name = ?
            LIMIT 1
          ))
        )
      GROUP BY DATE_FORMAT(hp.in_date, '%Y-%m')
      ORDER BY month;
      `,
        [username, siteWide, username],
      );

      // ✅ ตรวจสอบผลลัพธ์ และจัดรูปแบบให้อ่านง่าย
      return result.map((row: any) => ({
        month: row.month,
        avgStayDays: Number(row.avg_stay_days),
      }));
    } catch (error) {
      console.error('Error fetching average stay trend:', error);
      throw new Error('Failed to fetch average stay trend');
    }
  }
}
