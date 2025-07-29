import { Injectable, OnModuleInit } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not, IsNull } from 'typeorm';
import { Sensor } from '../sensor/entities/sensor.entity';
import { Patient } from '../patient/entities/patient.entity';
import * as mqtt from 'mqtt';

@Injectable()
export class MqttService implements OnModuleInit {
  private client: mqtt.MqttClient;
  public readonly patientPositionMap: Map<number, number> = new Map();
  private macToPatientIdMap: Map<string, number> = new Map();

  constructor(
    @InjectRepository(Sensor)
    private sensorRepository: Repository<Sensor>,

    @InjectRepository(Patient)
    private patientRepository: Repository<Patient>,
  ) {}

  async onModuleInit() {
    const sensors = await this.sensorRepository.find({
      where: { mac: Not(IsNull()) },
    });

    const macList = sensors.map((sensor) => sensor.mac);
    console.log('MACs from DB:', macList);

    for (const sensor of sensors) {
      const patient = await this.patientRepository.findOne({
        where: { sensors_id: sensor.id },
      });
      if (patient) {
        this.macToPatientIdMap.set(sensor.mac, patient.patient_id);
      }
    }

    this.client = mqtt.connect('mqtt:192.168.0.248:1883', {
      clientId: 'nestjs_' + Math.random().toString(16).substr(2, 8),
      username: 'web',
      password: 'BfXqj5Fx',
      protocol: 'mqtt',
      protocolVersion: 4,
      clean: true,
      reconnectPeriod: 1000,
      connectTimeout: 30000,
    });

    this.client.on('connect', () => {
      console.log('Connected to MQTT broker');

      macList.forEach((mac) => {
        const topic = `posture/${mac}`;
        this.client.subscribe(topic, { qos: 0 }, (err) => {
          if (err) {
            console.error(`❌ Subscribe failed for topic ${topic}`, err);
          } else {
            console.log(`📡 Subscribed to topic: ${topic}`);
          }
        });
      });
    });

    this.client.on('message', (topic, payload) => {
      try {
        const mac = topic.split('/')[1];
        const raw = payload.toString().trim();
        const position = parseInt(raw, 10)+ 1;

        if (isNaN(position)) {
          console.warn(
            `⚠️ Invalid position value "${raw}" from topic "${topic}"`,
          );
          return;
        }
        //console.log(`📩 Received position from MAC ${mac}: ${position}, after adding 1: ${position}`);
        const patientId = this.macToPatientIdMap.get(mac);
        if (patientId) {
          this.patientPositionMap.set(patientId, position);
        } else {
          //console.warn(`⚠️ No patient mapped for MAC: ${mac}`);
        }
      } catch (err) {
        console.error('❌ Error while processing MQTT message:', err);
      }
    });

    this.client.on('error', (err) => {
      console.error('❌ MQTT error:', err);
    });
  }
}
