import { Module } from '@nestjs/common';
import { ProvinceService } from './province.service';
import { ProvinceController } from './province.controller';
import { Province } from './entities/province.entity';
import { TypeOrmModule } from '@nestjs/typeorm';

@Module({
  controllers: [ProvinceController],
  providers: [ProvinceService],
  imports: [TypeOrmModule.forFeature([Province])],
  exports: [ProvinceService, TypeOrmModule],
})
export class ProvinceModule {}
