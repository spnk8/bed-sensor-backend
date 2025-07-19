import { WebSocketGateway, WebSocketServer, OnGatewayInit } from '@nestjs/websockets';
import { Server } from 'socket.io';
import { Injectable } from '@nestjs/common';
import { PatientService } from './patient.service';
import { MqttService } from '../mqtt/mqtt.service';

@WebSocketGateway({ cors: { origin: '*', credentials: false } })
@Injectable()
export class PatientGateway implements OnGatewayInit {
  @WebSocketServer() server!: Server;
  constructor(private readonly pSvc: PatientService, private readonly mqtt: MqttService) {}

  async afterInit() {
    const ps = await this.pSvc.getAllPatient();
    const init = ps.map(p => ({
      id: p.patient_id,
      status: p.status,
      position: this.mqtt.getVital(p.patient_id, 1),
      oxygen: this.mqtt.getVital(p.patient_id, 2),
      heartRate: this.mqtt.getVital(p.patient_id, 3),
    }));
    this.server.emit('patientInit', init);
    this.mqtt.onUpdate((pid, sid, value) => this.server.emit('vitalUpdate', { patientId: pid, sensorTypeId: sid, value }));
  }
}
