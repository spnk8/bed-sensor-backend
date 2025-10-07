export class AdminStatsDto {
  onlineSensors: number;
  totalSensors: number;
  totalUsers: number;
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
