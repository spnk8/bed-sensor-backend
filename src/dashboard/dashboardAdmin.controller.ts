import { Controller, Get, Query } from '@nestjs/common';
import { AdminDashboardService } from './dashboardAdmin.service';

@Controller('admin-dashboard')
export class AdminDashboardController {
  constructor(private readonly dashboardService: AdminDashboardService) {}

  @Get('stats')
  async getStats() {
    return await this.dashboardService.getStats();
  }

  @Get('sensors/pie')
  async getSensorUsagePie() {
    return await this.dashboardService.getSensorUsagePie();
  }

  @Get('notifications/daily')
  async getNotificationsPerDay(@Query('days') days?: number) {
    const d = days ?? 7;
    return await this.dashboardService.getNotificationsPerDay(d);
  }

  @Get('notifications/hourly')
  async getNotificationsPerHour(@Query('days') days?: number) {
    const d = days ?? 30;
    return await this.dashboardService.getNotificationsPerHour(d);
  }
}
