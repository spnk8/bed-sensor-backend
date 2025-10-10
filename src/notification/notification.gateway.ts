import {
  WebSocketGateway,
  WebSocketServer,
  SubscribeMessage,
  MessageBody,
  ConnectedSocket,
  OnGatewayConnection,
  OnGatewayDisconnect,
} from '@nestjs/websockets';
import { Server, Socket } from 'socket.io';
import { NotificationService, NotificationItem } from './notification.service';
import { CreateNotificationDto } from './dto/create-notification.dto';

@WebSocketGateway({
  cors: {
    origin: '*',
  },
})
export class NotificationGateway
  implements OnGatewayConnection, OnGatewayDisconnect
{
  @WebSocketServer()
  server: Server;

  constructor(private readonly notificationService: NotificationService) {
    // ตั้งค่า callback สำหรับส่ง real-time notification
    this.notificationService.setNotificationCreatedCallback((notification) => {
      void this.broadcastNotification(notification);
    });

    // ตั้งค่า callback สำหรับเมื่อมีการยืนยัน notification
    this.notificationService.setNotificationConfirmedCallback(
      async (patientId: number, sensorTypeId: number) => {
        this.server.emit('notificationConfirmed', {
          patient_id: patientId,
          sensor_type_id: sensorTypeId,
          timestamp: new Date(),
        });
        this.server.emit('recheckSensorCondition', {
          patient_id: patientId,
          sensor_type_id: sensorTypeId,
        });
      },
    );
  }

  handleConnection(client: Socket) {
    // client connected
  }

  handleDisconnect(client: Socket) {
    // client disconnected
  }

  @SubscribeMessage('joinRoom')
  handleJoinRoom(
    @MessageBody() data: { userId: number; room: string },
    @ConnectedSocket() client: Socket,
  ) {
    client.join(data.room);
  }

  @SubscribeMessage('leaveRoom')
  handleLeaveRoom(
    @MessageBody() data: { room: string },
    @ConnectedSocket() client: Socket,
  ) {
    client.leave(data.room);
  }

  // ส่ง notification ไปยัง client ทั้งหมด
  async broadcastNotification(notification: any) {
    this.server.emit('newNotification', notification);
  }

  // ส่ง notification ไปยัง user เฉพาะ
  async sendNotificationToUser(userId: number, notification: any) {
    this.server.to(`user_${userId}`).emit('newNotification', notification);
  }

  // ส่ง notification ไปยัง room เฉพาะ (เช่น floor, building)
  async sendNotificationToRoom(room: string, notification: any) {
    this.server.to(room).emit('newNotification', notification);
  }

  // สร้าง notification และส่ง real-time
  async createAndBroadcast(createNotificationDto: CreateNotificationDto) {
    const notification = await this.notificationService.create(
      createNotificationDto,
    );

    // ✅ ส่ง broadcast ให้ทุกคนเสมอ
    await this.broadcastNotification(notification);
    
    // ถ้ามี user_id เฉพาะ ส่งเพิ่มให้ user นั้นด้วย (เป็นการส่งซ้ำเพื่อให้แน่ใจ)
    if (notification.user_id) {
      await this.sendNotificationToUser(notification.user_id, notification);
    }

    return notification;
  }

  // สร้าง sensor alert และส่ง real-time
  async createSensorAlertAndBroadcast(alertData: {
    patient_id: number;
    patient_name: string;
    sensor_type_id: number;
    sensor_type_name: string;
    alertType: string;
    sensorValue: any;
    threshold: any;
    user_id?: number;
  }) {
    const notification = await this.notificationService.createSensorAlert(
      alertData.patient_id,
      alertData.patient_name,
      alertData.sensor_type_id,
      alertData.sensor_type_name,
      alertData.alertType,
      alertData.sensorValue,
      alertData.threshold,
      alertData.user_id,
    );

    await this.broadcastNotification(notification);
    await this.sendNotificationToRoom(
      `patient_${alertData.patient_id}`,
      notification,
    );

    if (alertData.user_id) {
      await this.sendNotificationToUser(alertData.user_id, notification);
    }

    return notification;
  }
}
