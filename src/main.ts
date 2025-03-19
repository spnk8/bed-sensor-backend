import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import * as express from 'express'; // ใช้ express static

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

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
