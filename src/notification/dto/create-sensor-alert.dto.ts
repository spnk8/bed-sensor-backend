export class CreateSensorAlertDto {
  patient_id: number;
  patient_name: string;
  sensor_type_id: number;
  sensor_type_name: string;
  alertType: string;
  sensorValue: any;
  threshold?: any;
  user_id?: number;
}
