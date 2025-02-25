import { AuthModule } from './auth/auth.module';
import { AuthController } from './auth/auth.controller';
import { AuthService } from './auth/auth.service';
import { UsersModule } from './user/users.module';
import { UsersController } from './user/users.controller';
import { UsersService } from './user/users.service';
import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { PatientModule } from './patient/patient.module';

@Module({
  imports: [AuthModule, UsersModule, PatientModule],
  controllers: [AuthController, UsersController, AppController],
  providers: [AuthService, UsersService, AppService],
})
export class AppModule {}
