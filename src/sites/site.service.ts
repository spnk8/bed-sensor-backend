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

  async create(createSiteDto: CreateSiteDto): Promise<Site> {
    const site = this.siteRepository.create(createSiteDto);
    return this.siteRepository.save(site);
  }

  async findAll(): Promise<Site[]> {
    return this.siteRepository.find({
      relations: {
        buildings: {
          floors: true,
        },
      },
    });
  }

  async findOne(id: number): Promise<Site> {
    const site = await this.siteRepository.findOne({
      where: { id },
      relations: {
        buildings: {
          floors: true,
        },
      },
    });

    if (!site) {
      throw new NotFoundException(`Site with id ${id} not found`);
    }
    return site;
  }

  async update(id: number, updateSiteDto: UpdateSiteDto): Promise<Site> {
    await this.siteRepository.update(id, updateSiteDto);
    const updated = await this.siteRepository.findOne({
      where: { id },
      relations: {
        buildings: {
          floors: true,
        },
      },
    });
    if (!updated) {
      throw new NotFoundException(`Site with id ${id} not found`);
    }
    return updated;
  }

  async remove(id: number): Promise<void> {
    const result = await this.siteRepository.delete(id);
    if (result.affected === 0) {
      throw new NotFoundException(`Site with id ${id} not found`);
    }
  }
}
