import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Site } from './entities/site.entity';
import { CreateSiteDto } from './dto/create-site.dto';
import { UpdateSiteDto } from './dto/update-site.dto';

@Injectable()
export class SiteService {
  constructor(
    @InjectRepository(Site)
    private readonly siteRepository: Repository<Site>,
  ) {}

  create(createSiteDto: CreateSiteDto): Promise<Site> {
    const site = this.siteRepository.create(createSiteDto);
    return this.siteRepository.save(site);
  }

  findAll(): Promise<Site[]> {
    return this.siteRepository.find();
  }

  async findOne(id: number): Promise<Site> {
    const site = await this.siteRepository.findOne({ where: { id } });
    if (!site) {
      throw new NotFoundException(`Site with id ${id} not found`);
    }
    return site;
  }

  async update(id: number, updateSiteDto: UpdateSiteDto): Promise<Site> {
    const site = await this.findOne(id);
    const updated = this.siteRepository.merge(site, updateSiteDto);
    return this.siteRepository.save(updated);
  }

  async remove(id: number): Promise<void> {
    const site = await this.findOne(id);
    await this.siteRepository.remove(site);
  }
}
