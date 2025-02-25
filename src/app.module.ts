import { UsersModule } from './user/users.module';
import { UsersController } from './user/users.controller';
import { UsersService } from './user/users.service';
import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { PatientModule } from './patient/patient.module';

@Module({
  imports: [UsersModule, PatientModule],
  controllers: [UsersController, AppController],
  providers: [UsersService, AppService],
})
export class AppModule {}
