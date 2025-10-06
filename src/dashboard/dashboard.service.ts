import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not, DataSource } from 'typeorm';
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
    private dataSource: DataSource, // ✅ เพิ่ม DataSource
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
    if (!siteWide) {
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

    const query = this.patientRepo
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
      END`,
        'age_band',
      )
      .addSelect('COUNT(*)', 'patients')
      .innerJoin('p.department', 'd')
      .where('p.status = 1');

    if (!siteWide) {
      query
        .andWhere('p.department_id = :deptId', { deptId: user.department_id })
        .andWhere('p.floor_id = :floorId', { floorId: user.floor_id });
    } else {
      query.andWhere('p.site_id = :siteId', { siteId: user.site_id });
    }

    query.groupBy('d.department_name').addGroupBy('age_band');

    return query.getRawMany();
  }

  async getAdmitTrend(
    username: string,
    days = 30,
    siteWide = false,
  ): Promise<AdmitTrend[]> {
    const user = await this.userRepo.findOne({
      where: { user_name: username },
    });
    if (!user) return [];

    const siteId = user.site_id;
    const deptId = user.department_id;
    const floorId = user.floor_id;

    const queryRunner = this.dataSource.createQueryRunner();
    await queryRunner.connect();

    try {
      const raw: { date: string; cnt: number }[] = await queryRunner.query(
        `
      WITH RECURSIVE dates AS (
        SELECT CAST(CURDATE() - INTERVAL ? DAY AS DATE) AS d
        UNION ALL
        SELECT d + INTERVAL 1 DAY FROM dates WHERE d < CURDATE()
      )
      SELECT DATE_FORMAT(dates.d, '%Y-%m-%d') AS date,
             COALESCE(t.cnt, 0) AS cnt
      FROM dates
      LEFT JOIN (
        SELECT DATE(p.admitDate) AS d, COUNT(*) AS cnt
        FROM patient p
        WHERE p.admitDate >= CURDATE() - INTERVAL ? DAY
          AND p.admitDate < CURDATE() + INTERVAL 1 DAY
          ${siteWide ? 'AND p.site_id = ?' : 'AND p.site_id = ? AND p.department_id = ? AND p.floor_id = ?'}
        GROUP BY DATE(p.admitDate)
      ) AS t
      ON t.d = dates.d
      ORDER BY dates.d;
      `,
        siteWide ? [days, days, siteId] : [days, days, siteId, deptId, floorId],
      );

      return raw.map((r) => ({ date: r.date, cnt: Number(r.cnt) }));
    } finally {
      await queryRunner.release();
    }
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
          ? `AND bl.site_id = u.site_id`
          : `AND db.department_id = u.department_id 
             AND db.floor_id = u.floor_id 
             AND bl.site_id = u.site_id`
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
          ? `AND bl.site_id = u.site_id`
          : `AND db.department_id = u.department_id 
             AND db.floor_id = u.floor_id 
             AND bl.site_id = u.site_id`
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
}
