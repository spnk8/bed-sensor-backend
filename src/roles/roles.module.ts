import { Module } from '@nestjs/common';
import { RolesService } from './roles.service';
import { RolesController } from './roles.controller';
import { Role } from './entities/role.entity';
import { TypeOrmModule } from '@nestjs/typeorm/dist/typeorm.module';

@Module({
  controllers: [RolesController],
  providers: [RolesService],
    imports: [TypeOrmModule.forFeature([Role])],
    exports: [RolesService,TypeOrmModule],
  
})
export class RolesModule {}
