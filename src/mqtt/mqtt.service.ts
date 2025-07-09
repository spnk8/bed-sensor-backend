import { Injectable, OnModuleInit } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not, IsNull } from 'typeorm';
import { Sensor } from '../sensor/entities/sensor.entity';
import * as mqtt from 'mqtt';

@Injectable()
export class MqttService implements OnModuleInit {
  private client: mqtt.MqttClient;

  constructor(
    @InjectRepository(Sensor)
    private sensorRepository: Repository<Sensor>,
  ) {}

  async onModuleInit() {
    const sensors = await this.sensorRepository.find({
      where: { mac: Not(IsNull()) },
    });
    const macList = sensors.map((sensor) => sensor.mac);
    console.log('MACs from DB:', macList);

    this.client = mqtt.connect('mqtt://192.168.1.176:1883', {
      clientId: 'nestjs_' + Math.random().toString(16).substr(2, 8),
      username: 'web',
      password: 'BfXqj5Fx',
      protocol: 'mqtt',
      protocolVersion: 4,
      clean: true, //
      reconnectPeriod: 1000,
      connectTimeout: 30 * 1000,
    });

    this.client.on('connect', () => {
      console.log('✅ Connected to MQTT broker');

      macList.forEach((mac) => {
        const topics = [`bed/${mac}`, `posture/${mac}`, `pre_posture/${mac}`];
        topics.forEach((topic) => {
          this.client.subscribe(topic, { qos: 0 }, (err) => {
            if (err) {
              console.error(`❌ Subscribe failed for topic ${topic}`, err);
            } else {
              console.log(`📡 Subscribed to topic: ${topic}`);
            }
          });
        });
      });
    });

    this.client.on('message', (topic, message) => {
      console.log(`Message received [${topic}]: ${message.toString()}`);
    });

    this.client.on('error', (err) => {
      console.error('❌ MQTT error:', err);
    });
  }
}
