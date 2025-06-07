import { Injectable, NotFoundException } from '@nestjs/common';
import { CreateProfileDto } from './dto/create-profile.dto';
import { UpdateProfileDto } from './dto/update-profile.dto';
import { Profile } from './entities/profile.entity';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm/repository/Repository';
import * as fs from 'fs';
import { ConfigService } from '@nestjs/config';

import * as path from 'path';
@Injectable()
export class ProfileService {
constructor(
    @InjectRepository(Profile)
    private profilesRepository: Repository<Profile>,
    private readonly configService: ConfigService
  ) {}
  create(createProfileDto: CreateProfileDto) {
    return 'This action adds a new Patient';
  }

  findAll() {
    return `This action returns all Patient`;
  }

  async getProfileByID(id: number): Promise<Profile | null> {
    const profile = await this.profilesRepository.findOneBy({ id: id });

    if (!profile) {
      throw new Error(`User with id ${id} not found`);
    }

    if (profile.photo) {
      const baseUrl =
        this.configService.get<string>('BASE_URL') ?? 'http://localhost:3000';
      profile.photo = `${baseUrl}${profile.photo}`;
    }

    return profile;
  }

  update(id: number, updateProfileDto: UpdateProfileDto) {
    return `This action updates a #${id} Patient`;
  }

async deletePatient(id: number): Promise<void> {
    const profile = await this.profilesRepository.findOneBy({ id });

    if (!profile) {
      throw new NotFoundException(`Patient with id ${id} not found`);
    }

    // ✅ ตรวจสอบว่ามีรูปไหม และลบออกจากเซิร์ฟเวอร์
    if (profile.photo) {
      const imagePath = path.join(
        __dirname,
        '../../uploads/profile',
        profile.photo.replace('/uploads/profile', ''),
      );
      if (fs.existsSync(imagePath)) {
        fs.unlinkSync(imagePath);
      }
    }
  }

  async updateProfileImage(id: number, imagePath: string) {
      const profile = await this.profilesRepository.findOneBy({ id: id });
  
      if (!profile) {
        throw new NotFoundException(`❌ Patient with id ${id} not found`);
      }
  
      // 🔹 ลบรูปเก่า (ถ้ามี)
      if (profile.photo) {
        await this.deleteOldImage(profile.photo);
      }
  
      // 🔹 อัปเดตรูปใหม่ในฐานข้อมูล
      await this.profilesRepository.update(id, { photo: imagePath });
  
      const updatedPatient = await this.profilesRepository.findOneBy({
        id: id,
      });
  
      return updatedPatient;
    }


    async deleteOldImage(oldImagePath: string) {
        if (!oldImagePath) return;
    
        const imagePath = path.join(
          __dirname,
          '../../uploads/profile',
          path.basename(oldImagePath),
        );
    
        fs.access(imagePath, fs.constants.F_OK, (err) => {
          if (!err) {
            fs.unlink(imagePath, (err) => {
              if (err) console.error('❌ Error deleting old image:', err);
            });
          }
        });
      }
}
