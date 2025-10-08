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

  @Get('notifications/categories')
  async getNotificationCategoryComparison(
    @Query('dept_building_id') deptBuildingId?: string,
    @Query('start_date') startDate?: string,
    @Query('end_date') endDate?: string,
  ) {
    const parsedDeptId = deptBuildingId ? Number(deptBuildingId) : undefined;
    const validDeptId =
      parsedDeptId && !Number.isNaN(parsedDeptId) ? parsedDeptId : undefined;

    return await this.dashboardService.getNotificationCategoryComparison({
      deptBuildingId: validDeptId,
      startDate,
      endDate,
    });
  }

  @Get('notifications/signals')
  async getNotificationSignalVolume(
    @Query('dept_building_id') deptBuildingId?: string,
    @Query('start_date') startDate?: string,
    @Query('end_date') endDate?: string,
    @Query('granularity') granularity?: string,
  ) {
    const parsedDeptId = deptBuildingId ? Number(deptBuildingId) : undefined;
    const validDeptId =
      parsedDeptId && !Number.isNaN(parsedDeptId) ? parsedDeptId : undefined;

    return await this.dashboardService.getNotificationSignalVolume({
      deptBuildingId: validDeptId,
      startDate,
      endDate,
      granularity:
        granularity === 'hour' ||
        granularity === 'day' ||
        granularity === 'month' ||
        granularity === 'year'
          ? granularity
          : undefined,
    });
  }
}
