import { AuthModule } from './auth/auth.module';
// import { AuthController } from './auth/auth.controller';
// import { AuthService } from './auth/auth.service';
import { UsersModule } from './user/users.module';
import { UsersController } from './user/users.controller';
import { UsersService } from './user/users.service';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { PatientModule } from './patient/patient.module';
import { Module } from '@nestjs/common';

@Module({
  imports: [AuthModule, UsersModule, PatientModule],
  controllers: [UsersController, AppController],
  providers: [UsersService, AppService],
})
export class AppModule {}
