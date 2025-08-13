import {
  Controller,
  Get,
  Post,
  Put,
  Delete,
  Param,
  Body,
  ParseIntPipe,
  HttpCode,
  HttpStatus,
} from '@nestjs/common';
import { ApiTags, ApiOperation, ApiResponse, ApiParam } from '@nestjs/swagger';
import { SiteService } from './site.service';
import { CreateSiteDto } from './dto/create-site.dto';
import { UpdateSiteDto } from './dto/update-site.dto';
import { Site } from './entities/site.entity';

@ApiTags('sites')
@Controller('sites')
export class SiteController {
  constructor(private readonly siteService: SiteService) {}

  @Post()
  @ApiOperation({ summary: 'Create a new site' })
  @ApiResponse({
    status: 201,
    description: 'Site created successfully.',
    type: Site,
  })
  create(@Body() createSiteDto: CreateSiteDto): Promise<Site> {
    return this.siteService.create(createSiteDto);
  }

  @Get()
  @ApiOperation({ summary: 'Get all sites' })
  @ApiResponse({ status: 200, description: 'List of sites.', type: [Site] })
  findAll(): Promise<Site[]> {
    return this.siteService.findAll();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get a site by id' })
  @ApiParam({ name: 'id', description: 'Site ID', type: Number })
  @ApiResponse({ status: 200, description: 'Site details.', type: Site })
  findOne(@Param('id', ParseIntPipe) id: number): Promise<Site> {
    return this.siteService.findOne(id);
  }

  @Put(':id')
  @ApiOperation({ summary: 'Update a site by id' })
  @ApiParam({ name: 'id', description: 'Site ID', type: Number })
  @ApiResponse({
    status: 200,
    description: 'Site updated successfully.',
    type: Site,
  })
  update(
    @Param('id', ParseIntPipe) id: number,
    @Body() updateSiteDto: UpdateSiteDto,
  ): Promise<Site> {
    return this.siteService.update(id, updateSiteDto);
  }

  @Delete(':id')
  @HttpCode(HttpStatus.NO_CONTENT)
  @ApiOperation({ summary: 'Delete a site by id' })
  @ApiParam({ name: 'id', description: 'Site ID', type: Number })
  @ApiResponse({ status: 204, description: 'Site deleted successfully.' })
  remove(@Param('id', ParseIntPipe) id: number): Promise<void> {
    // ✅ เพิ่ม Promise<void>
    return this.siteService.remove(id);
  }
}
