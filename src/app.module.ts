import { AuthModule } from './auth/auth.module';
// import { AuthController } from './auth/auth.controller';
// import { AuthService } from './auth/auth.service';
import { UsersModule } from './user/users.module';
import { UsersController } from './user/users.controller';
import { UsersService } from './user/users.service';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { PatientModule } from './patient/patient.module';
import { AuthService } from './auth/auth.service';
import { AuthController } from './auth/auth.controller';
import { Module } from '@nestjs/common';
// import { NotiTemplateModule } from './noti-template/noti-template.module';
// import { TypeOrmModule } from '@nestjs/typeorm';

@Module({
  imports: [
    AuthModule,
    UsersModule,
    PatientModule,
    // NotiTemplateModule,
  ],
  controllers: [AuthController, UsersController, AppController],
  providers: [AuthService, UsersService, AppService],
})
export class AppModule {}

// @Module({
//   imports: [
//     TypeOrmModule.forRoot({
//       type: 'mysql',
//       host: 'localhost',
//       port: 3306,
//       username: 'root',
//       password: 'password',
//       database: 'test_db',
//       autoLoadEntities: true,
//       synchronize: true,
//     }),
//     AuthModule,
//     UsersModule,
//     PatientModule,
//     NotiTemplateModule,
//   ],
//   controllers: [AuthController, UsersController, AppController],
//   providers: [AuthService, UsersService, AppService],
// })
// export class AppModule {}
