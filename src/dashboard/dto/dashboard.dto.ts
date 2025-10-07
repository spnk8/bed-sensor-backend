// สถิติรวม
export class StatsDto {
  patientCount: number;
  availableBeds: number;
  totalBeds: number;
  notifications: number;
  completedPatients: number;
}

// Gender Chart
export class GenderRowDto {
  gender_label: string;
  patient: number;
}

// Age Groups
export class AgeGroupRowDto {
  department_name: string;
  age_band: string;
  patient: number;
}

// Admit Trend
export class AdmitTrendRowDto {
  date: string; // YYYY-MM-DD
  cnt: number;
}
