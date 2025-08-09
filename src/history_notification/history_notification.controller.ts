import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
} from '@nestjs/common';
import { HistoryNotificationService } from './history_notification.service';
import { CreateHistoryNotificationDto } from './dto/create-history_notification.dto';
import { UpdateHistoryNotificationDto } from './dto/update-history_notification.dto';

@Controller('history-notification')
export class HistoryNotificationController {
  constructor(
    private readonly historyNotificationService: HistoryNotificationService,
  ) {}

  @Post()
  create(@Body() createHistoryNotificationDto: CreateHistoryNotificationDto) {
    return this.historyNotificationService.create(createHistoryNotificationDto);
  }

  @Get()
  findAll() {
    return this.historyNotificationService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.historyNotificationService.findOne(+id);
  }

  // @Patch(':id')
  // update(@Param('id') id: string, @Body() updateHistoryNotificationDto: UpdateHistoryNotificationDto) {
  //   return this.historyNotificationService.update(+id, updateHistoryNotificationDto);
  // }

  // @Delete(':id')
  // remove(@Param('id') id: string) {
  //   return this.historyNotificationService.remove(+id);
  // }
}
