import { Controller, Get, Query } from '@nestjs/common';
import { DashboardService } from './dashboard.service';
import {
  StatsDto,
  GenderRowDto,
  AgeGroupRowDto,
  AdmitTrendRowDto,
} from './dto/dashboard.dto';

@Controller('dashboard')
export class DashboardController {
  constructor(private readonly dashboardService: DashboardService) {}

  @Get('stats')
  async getStats(@Query('username') username: string): Promise<StatsDto> {
    return this.dashboardService.getStats(username);
  }

  @Get('charts/gender')
  async getGender(
    @Query('username') username: string,
  ): Promise<GenderRowDto[]> {
    return this.dashboardService.getGenderChart(username);
  }

  @Get('charts/age-groups')
  async getAgeGroups(
    @Query('username') username: string,
  ): Promise<AgeGroupRowDto[]> {
    return this.dashboardService.getAgeGroups(username);
  }

  @Get('charts/admit-trend')
  async getAdmitTrend(
    @Query('username') username: string,
    @Query('days') days?: string,
  ): Promise<AdmitTrendRowDto[]> {
    return this.dashboardService.getAdmitTrend(username, Number(days) || 30);
  }
}
