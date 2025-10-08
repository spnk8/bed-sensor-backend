export class AdminStatsDto {
  patientCount: number;
  sensorsOnline: number;
  totalSensors: number;
  usersCount: number;
  notificationsCount: number;
}

export class SensorStatusDto {
  assigned: number;
  unassigned: number;
}

export class NotificationTypeDto {
  date: string;
  noti_type: string;
  cnt: number;
}

export class NotificationTrendDto {
  hour: string;
  noti_type: string;
  cnt: number;
}

export class NotificationCategoryComparisonResponseDto {
  labels: string[];
  values: number[];
  total: number;
  startDate: string;
  endDate: string;
}

export class NotificationSignalVolumeResponseDto {
  labels: string[];
  series: Record<string, number[]>;
  totals: Record<string, number>;
  startDate: string;
  endDate: string;
  granularity: 'hour' | 'day' | 'month' | 'year';
}
