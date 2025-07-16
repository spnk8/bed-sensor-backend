import {
  WebSocketGateway,
  WebSocketServer,
  OnGatewayInit,
} from '@nestjs/websockets';
import { Server } from 'socket.io';
import { PatientService } from './patient.service';
import { MqttService } from '../mqtt/mqtt.service';

@WebSocketGateway({ cors: true })
export class PatientGateway implements OnGatewayInit {
  @WebSocketServer()
  server: Server;

  constructor(
    private readonly patientService: PatientService,
    private readonly mqttService: MqttService,
  ) {}

  afterInit() {
    this.startRealTimeUpdates();
  }

  private startRealTimeUpdates() {
    setInterval(async () => {
      const patients = await this.patientService.getAllPatient();

      const data = patients.map((patient) => ({
        id: patient.patient_id,
        oxygen: patient.oxygen,
        heartRate: patient.heartRate,
        status: patient.status,
        position:
          this.mqttService.patientPositionMap.get(patient.patient_id) ?? null,
      }));

      this.server.emit('patientVitalsUpdate', data);
    }, 1000);
  }
}
