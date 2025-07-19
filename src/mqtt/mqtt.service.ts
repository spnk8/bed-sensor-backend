import { Injectable, OnModuleInit } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not, IsNull } from 'typeorm';
import { Sensor } from '../sensor/entities/sensor.entity';
import { Patient } from '../patient/entities/patient.entity';
import * as mqtt from 'mqtt';

/**
 *  MQTT ▸ posture/<mac>
 *    •  -1  → offline
 *    •   0‑4 → posture, add +1 → 1‑5
 */
@Injectable()
export class MqttService implements OnModuleInit {
  private client!: mqtt.MqttClient;

  /** patientId -> mapped position (-1 | 1‑5) */
  public readonly patientPositionMap = new Map<number, number>();

  /** mac -> patientId  */
  private macToPatientIdMap = new Map<string, number>();

  /** mac -> last message time (ms) */
  private sensorLastSeen = new Map<string, number>();

  constructor(
    @InjectRepository(Sensor)
    private readonly sensorRepository: Repository<Sensor>,
    @InjectRepository(Patient)
    private readonly patientRepository: Repository<Patient>,
  ) {}

  /* ------------------------------------------------------------------ */
  async onModuleInit() {
    await this.buildMacMaps();
    this.initMqttClient();
  }

  /* ------------------------------------------------------------------ */
  /** map mac ➜ patientId  (once at startup, call again after sensor CRUD) */
  private async buildMacMaps() {
    const sensors = await this.sensorRepository.find({ where: { mac: Not(IsNull()) } });
    for (const sensor of sensors) {
      const patient = await this.patientRepository.findOne({
        where: { sensors_id: sensor.id },
      });
      if (patient) {
        this.macToPatientIdMap.set(sensor.mac, patient.patient_id);
      }
    }
  }

  /* ------------------------------------------------------------------ */
  private initMqttClient() {
    this.client = mqtt.connect('mqtt://localhost:1883', {
      clientId: 'nestjs_' + Math.random().toString(16).slice(2, 10),
      username: 'web',
      password: 'BfXqj5Fx',
      clean: true,
      reconnectPeriod: 1_000,
      connectTimeout: 30_000,
    });

    /* --- connected --------------------------------------------------- */
    this.client.on('connect', () => {
      console.log('✅ connected to MQTT broker');

      for (const mac of this.macToPatientIdMap.keys()) {
        this.client.subscribe(`posture/${mac}`);
        // start as offline; retained value will overwrite if sensor online
        const patientId = this.macToPatientIdMap.get(mac)!;
        this.patientPositionMap.set(patientId, -1);
      }
    });

    /* --- incoming messages ------------------------------------------- */
    this.client.on('message', (topic, payload) => {
      const mac = topic.split('/')[1];
      this.sensorLastSeen.set(mac, Date.now());

      const raw = payload.toString().trim();
      const num = parseInt(raw, 10);
      if (isNaN(num)) {
        console.warn(`⚠️ invalid payload "${raw}" from ${topic}`);
        return;
      }

      const patientId = this.macToPatientIdMap.get(mac);
      if (!patientId) return;

      const position = num === -1 ? -1 : num + 1; // -1 stays, 0‑4 → 1‑5
      this.patientPositionMap.set(patientId, position);
    });

    this.client.on('error', (err) => console.error('❌ MQTT error:', err));
  }

  /* ------------------------------------------------------------------ */
  /** call after adding/removing sensors to refresh subscriptions */
  async reloadSensorSubscriptions() {
    await this.buildMacMaps();

    if (!this.client.connected) return;
    // unsubscribe all current, then subscribe new set
    this.client.unsubscribe('#', () => {
      for (const mac of this.macToPatientIdMap.keys()) {
        this.client.subscribe(`posture/${mac}`);
        const patientId = this.macToPatientIdMap.get(mac)!;
        if (!this.patientPositionMap.has(patientId))
          this.patientPositionMap.set(patientId, -1);
      }
    });
  }
}
