import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import * as express from 'express'; // ใช้ express static
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  const config = new DocumentBuilder()
    .setTitle('User & Patient Management API') // ชื่อ API
    .setDescription('API documentation for managing users and patients') // คำอธิบาย
    .setVersion('1.0') // เวอร์ชัน
    .addTag('users') // หมวดหมู่ Users
    .addTag('patients') // หมวดหมู่ Patients
    .addBearerAuth() // เพิ่ม Authentication แบบ Bearer Token
    .build();

  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api/docs', app, document); // เรียก Swagger ที่ `/api/docs`

  // เปิดใช้งาน CORS
  app.enableCors({
    origin: 'http://localhost:9000', // URL ของ Frontend
    methods: 'GET,HEAD,PUT,PATCH,POST,DELETE',
    allowedHeaders: 'Content-Type, Authorization',
  });

  // เสิร์ฟ static files จากโฟลเดอร์ uploads
  app.use('/uploads', express.static('uploads'));

  // ฟังบนพอร์ตที่กำหนด
  await app.listen(process.env.PORT ?? 3000);
}
bootstrap();
