import { Injectable, OnModuleInit } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not, IsNull } from 'typeorm';
import { Sensor } from '../sensor/entities/sensor.entity';
import { Patient } from '../patient/entities/patient.entity';
import * as mqtt from 'mqtt';

const PREFIX: Record<number, string> = { 1: 'posture', 2: 'spo2', 3: 'heartrate' };
type Update = (pid: number, sid: number, v: number) => void;

@Injectable()
export class MqttService implements OnModuleInit {
  private client!: mqtt.MqttClient;
  private readonly map = new Map<number, Map<number, number>>();
  private readonly bind = new Map<string, { pid: number; sid: number; topic: string }>();
  private readonly listeners: Update[] = [];

  constructor(
    @InjectRepository(Sensor) private readonly sRepo: Repository<Sensor>,
    @InjectRepository(Patient) private readonly pRepo: Repository<Patient>,
  ) {}

  async onModuleInit() { await this.build(); this.init(); }
  onUpdate(cb: Update) { this.listeners.push(cb); }
  getVital(pid: number, sid: number) { return this.map.get(pid)?.get(sid) ?? -1; }

  async reloadSensorSubscriptions() {
    await this.build();
    if (!this.client?.connected) return;
    this.client.unsubscribe('#', () => {
      for (const { topic } of this.bind.values()) this.client.subscribe(topic);
    });
  }

  private async build() {
    this.bind.clear();
    const sensors = await this.sRepo.find({ where: { mac: Not(IsNull()) } });
    for (const s of sensors) {
      const p = await this.pRepo.findOne({ where: { sensors_id: s.id } });
      if (!p) continue;
      const sid = s.sensorType_Id ?? 1;
      const prefix = PREFIX[sid]; if (!prefix) continue;
      const topic = `${prefix}/${s.mac}`;
      this.bind.set(s.mac, { pid: p.patient_id, sid, topic });
      if (!this.map.has(p.patient_id)) this.map.set(p.patient_id, new Map());
      this.map.get(p.patient_id)!.set(sid, -1);
    }
  }

  private init() {
    this.client = mqtt.connect('mqtt://localhost:1883', {
      clientId: 'nestjs_' + Math.random().toString(16).slice(2, 10),
      username: 'web', password: 'BfXqj5Fx', reconnectPeriod: 1_000, connectTimeout: 30_000,
    });
    this.client.on('connect', () => { for (const { topic } of this.bind.values()) this.client.subscribe(topic); });
    this.client.on('message', (t, b) => {
      const mac = t.split('/')[1]; const m = this.bind.get(mac); if (!m) return;
      const n = parseInt(b.toString().trim(), 10); if (Number.isNaN(n)) return;
      const v = m.sid === 1 && n !== -1 ? n + 1 : n;
      this.map.get(m.pid)!.set(m.sid, v);
      for (const fn of this.listeners) fn(m.pid, m.sid, v);
    });
  }
}
