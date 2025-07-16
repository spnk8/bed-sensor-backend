import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AuthModule } from './auth/auth.module';
import { UsersModule } from './user/users.module';
import { PatientModule } from './patient/patient.module';
// import { NotiTemplateModule } from './noti-template/noti-template.module';
import { SiteModule } from './sites/site.module';
import { BuildingModule } from './buildings/building.module';
import { FloorsModule } from './floors/floors.module';
import { AuthController } from './auth/auth.controller';
import { AuthService } from './auth/auth.service';
import { UsersController } from './user/users.controller';
import { UsersService } from './user/users.service';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { DataSource } from 'typeorm/data-source/DataSource';
//import { User } from './user/entities/user.entity';
import { ServeStaticModule } from '@nestjs/serve-static';
import { join } from 'path';
import { ConfigModule } from '@nestjs/config';
import { RolesModule } from './roles/roles.module';
import { SensorsModule } from './sensor/sensor.module';
import { SensorsTypeModule } from './sensor-type/sensor-type.module';
import { ProvinceModule } from './province/province.module';
import { ProfileModule } from './profile/profile.module';
import { HistoryNotificationModule } from './history_notification/history_notification.module';

@Module({
  imports: [
    TypeOrmModule.forRoot({
      type: 'mysql',
      host: 'localhost',
      port: 3306,
      username: 'root',
      password: '',
      database: 'q',
      autoLoadEntities: true,
      synchronize: false,
    }),
    AuthModule,
    UsersModule,
    PatientModule,
    // NotiTemplateModule,
    SensorsModule,
    SensorsTypeModule,
    SiteModule,
    BuildingModule,
    FloorsModule,
    ProvinceModule,
    RolesModule,
    ProfileModule,
    HistoryNotificationModule,
    ConfigModule.forRoot({ isGlobal: true }),
    ServeStaticModule.forRoot({
      rootPath: join(__dirname, '..', 'uploads'),
      serveRoot: '/uploads/',
    }),
    HistoryNotificationModule,
  ],
  controllers: [AuthController, UsersController, AppController],
  providers: [AuthService, UsersService, AppService],
})
export class AppModule {
  constructor(private dataSource: DataSource) {}
}
