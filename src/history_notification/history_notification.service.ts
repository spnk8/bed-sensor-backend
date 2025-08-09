import { Injectable } from '@nestjs/common';
import { CreateHistoryNotificationDto } from './dto/create-history_notification.dto';
import { UpdateHistoryNotificationDto } from './dto/update-history_notification.dto';
import { HistoryNotification } from './entities/history_notification.entity';
import { Repository } from 'typeorm';
import { InjectRepository } from '@nestjs/typeorm';

@Injectable()
export class HistoryNotificationService {
  constructor(
    @InjectRepository(HistoryNotification)
    private historyNotificationRepository: Repository<HistoryNotification>,
  ) {}
  create(createHistoryNotificationDto: CreateHistoryNotificationDto) {
    return this.historyNotificationRepository.save(
      createHistoryNotificationDto,
    );
  }

  findAll() {
    return this.historyNotificationRepository.find();
  }

  findOne(id: number) {
    return this.historyNotificationRepository.findOne({ where: { Id: id } });
  }

  // update(id: number, updateHistoryNotificationDto: UpdateHistoryNotificationDto) {
  //   return `This action updates a #${id} historyNotification`;
  // }

  // remove(id: number) {
  //   return `This action removes a #${id} historyNotification`;
  // }
}
