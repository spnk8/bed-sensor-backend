import { Controller, Get, Post, Body, Patch, Param, Delete, UploadedFile, UseInterceptors } from '@nestjs/common';
import { ProfileService } from './profile.service';
import { CreateProfileDto } from './dto/create-profile.dto';
import { UpdateProfileDto } from './dto/update-profile.dto';
import { FileInterceptor } from '@nestjs/platform-express';
import { ApiOperation, ApiConsumes, ApiBody, ApiResponse } from '@nestjs/swagger';
import { diskStorage } from 'multer';
import { extname } from 'path';
import * as fs from 'fs';

@Controller('Profile')
export class ProfileController {
  constructor(private readonly ProfileService: ProfileService) {}

  @Post()
  async create(@Body() createProfileDto: CreateProfileDto) {
    return await this.ProfileService.create(createProfileDto);
  }

  @Get()
  async findAll() {
    return await this.ProfileService.findAll();
  }

  @Get(':id')
  async findOne(@Param('id') id: number) {
    return await this.ProfileService.getProfileByID(id);
  }

  @Patch(':id')
 async update(
    @Param('id') id: number,
    @Body() UpdateProfileDto: UpdateProfileDto,
  ) {
    return await this.ProfileService.update(id, UpdateProfileDto);
  }

  @Delete(':id')
  async remove(@Param('id') id: number) {
    return await this.ProfileService.deleteProfile(id);
  }

   @Post('upload')
    @UseInterceptors(
      FileInterceptor('image', {
        storage: diskStorage({
          destination: './uploads/temp', // 🔹 เก็บใน temp ก่อน
          filename: (req, file, callback) => {
            const uniqueSuffix =
              Date.now() + '-' + Math.round(Math.random() * 1e9);
            callback(null, uniqueSuffix + extname(file.originalname));
          },
        }),
      }),
    )
    @ApiOperation({ summary: 'Upload Profile image' })
    @ApiConsumes('multipart/form-data')
    @ApiBody({
      schema: {
        type: 'object',
        properties: {
          id: { type: 'number', example: 1 },
          image: { type: 'string', format: 'binary' },
        },
      },
    })
    @ApiResponse({ status: 201, description: 'File uploaded successfully' })
    async uploadFile(
      @UploadedFile() file: Express.Multer.File,
      @Body('id') id?: number,
    ) {
      if (!file) {
        throw new Error('❌ No file uploaded');
      }
  
      const tempFilePath = `/uploads/temp/${file.filename}`;
  
      if (id) {
        const finalFilePath = `/uploads/profile/${file.filename}`;
        fs.renameSync(
          `./uploads/temp/${file.filename}`,
          `./uploads/profile/${file.filename}`,
        );
  
        await this.ProfileService.updateProfileImage(id, finalFilePath);
        return { imageUrl: finalFilePath };
      }
  
      return { imageUrl: tempFilePath };
    }
}
