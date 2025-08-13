import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import * as express from 'express'; // ใช้ express static
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import { ConfigService } from '@nestjs/config';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  const configService = app.get(ConfigService);

  // Swagger Configuration
  const swaggerPath = configService.get<string>('SWAGGER_PATH', 'api/docs');
  if (configService.get<boolean>('ENABLE_SWAGGER', true)) {
    const config = new DocumentBuilder()
      .setTitle('User & Patient Management API') // ชื่อ API
      .setDescription('API documentation for managing users and patients') // คำอธิบาย
      .setVersion('1.0') // เวอร์ชัน
      .addTag('users') // หมวดหมู่ Users
      .addTag('patients') // หมวดหมู่ Patients
      .addBearerAuth() // เพิ่ม Authentication แบบ Bearer Token
      .build();

    const document = SwaggerModule.createDocument(app, config);
    SwaggerModule.setup(swaggerPath, app, document); // เรียก Swagger ที่ path ที่กำหนด
  }

  // เปิดใช้งาน CORS
  app.enableCors({
    origin: configService.get<string>(
      'http://localhost:9000',
      'https://bed-sensor-frontend-f2ddb9.gitlab.io',
    ), // URL ของ Frontend
    methods: configService.get<string>(
      'CORS_METHODS',
      'GET,HEAD,PUT,PATCH,POST,DELETE',
    ),
    allowedHeaders: configService.get<string>(
      'CORS_ALLOWED_HEADERS',
      'Content-Type, Authorization',
    ),
  });

  // เสิร์ฟ static files จากโฟลเดอร์ uploads
  const uploadPath = configService.get<string>('UPLOAD_PATH', 'uploads');
  app.use('/uploads', express.static(uploadPath));

  // ฟังบนพอร์ตที่กำหนด
  const port = configService.get<number>('PORT', 3000);
  await app.listen(port);

  console.log(`🚀 Application is running on: ${await app.getUrl()}`);
  console.log(
    `📚 Swagger docs available at: ${await app.getUrl()}/${swaggerPath}`,
  );
}
void bootstrap();
