import {
  Body,
  Controller,
  Delete,
  Get,
  Param,
  Patch,
  Post,
  UploadedFile,
  UseInterceptors,
} from '@nestjs/common';
import { SensorStatusService } from './sensor-status.service';
import { ApiBearerAuth } from '@nestjs/swagger/dist/decorators/api-bearer.decorator';
import { CreateSensorStatusDto } from './dto/create-sensor-status.dto';
import { MasterStatus } from './entities/sensor-status.entity';
import { UpdateSensorStatusDto } from './dto/update-sensor-status.dto';
import { FileInterceptor } from '@nestjs/platform-express';
import {
  ApiOperation,
  ApiConsumes,
  ApiBody,
  ApiResponse,
} from '@nestjs/swagger';
import { diskStorage } from 'multer';
import { extname } from 'path';
import * as fs from 'fs';

@ApiBearerAuth() // 📌 ใช้ Authentication แบบ Bearer Token
@Controller('master-status')
export class SensorStatusController {
  constructor(private readonly sensorStatusService: SensorStatusService) {}

  @Get()
  findAll() {
    return this.sensorStatusService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.sensorStatusService.findOneByID(+id);
  }

  @Post()
  async create(
    @Body() createSensorStatusDto: CreateSensorStatusDto,
  ): Promise<MasterStatus> {
    return await this.sensorStatusService.create(createSensorStatusDto);
  }

  @Patch(':id')
  async update(
    @Param('id') id: string,
    @Body() updateDto: UpdateSensorStatusDto,
  ): Promise<MasterStatus> {
    return await this.sensorStatusService.update(+id, updateDto);
  }

  @Delete(':id')
  async remove(@Param('id') id: string): Promise<void> {
    return await this.sensorStatusService.remove(+id);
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
  @ApiOperation({ summary: 'Upload sensor image' })
  @ApiConsumes('multipart/form-data')
  @ApiBody({
    schema: {
      type: 'object',
      properties: {
        statusId: { type: 'number', example: 1 },
        image: { type: 'string', format: 'binary' },
      },
    },
  })
  @ApiResponse({ status: 201, description: 'File uploaded successfully' })
  async uploadFile(
    @UploadedFile() file: Express.Multer.File,
    @Body('statusId') statusId?: number,
  ) {
    if (!file) {
      throw new Error('❌ No file uploaded');
    }

    const tempFilePath = `/uploads/temp/${file.filename}`;

    if (statusId) {
      const finalFilePath = `/uploads/${file.filename}`;
      fs.renameSync(
        `./uploads/temp/${file.filename}`,
        `./uploads/${file.filename}`,
      );

      await this.sensorStatusService.updateSensorImage(statusId, finalFilePath);
      return { imageUrl: finalFilePath };
    }

    return { imageUrl: tempFilePath };
  }
}
