import {
  WebSocketGateway,
  WebSocketServer,
  OnGatewayInit,
} from '@nestjs/websockets';
import { Server } from 'socket.io';
import { PatientService } from './patient.service';

@WebSocketGateway({ cors: true }) // อนุญาตให้ Frontend เชื่อมต่อ
export class PatientGateway implements OnGatewayInit {
  @WebSocketServer()
  server: Server;

  constructor(private readonly patientService: PatientService) {}

  afterInit() {
    console.log('WebSocket Server Started');
    this.startRealTimeUpdates();
  }

  // อัปเดต Oxygen, Heart Rate, Condition ทุก 1 วินาที
  private startRealTimeUpdates() {
    setInterval(async () => {
      const patients = (await this.patientService.getAllPatient()).map((patient) => ({
        id: patient.id,
        oxygen: patient.oxygen,
        heartRate: patient.heartRate,
      }));

      this.server.emit('patientVitalsUpdate', patients);
    }, 1000);
  }
}
