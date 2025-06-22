import { Injectable, NotFoundException } from '@nestjs/common';
import { CreateProvinceDto } from './dto/create-province.dto';
import { UpdateProvinceDto } from './dto/update-province.dto';
import { InjectRepository } from '@nestjs/typeorm';
import { Province } from './entities/province.entity';
import { Repository } from 'typeorm';

@Injectable()
export class ProvinceService {
    constructor(
      @InjectRepository(Province)
      private readonly provinceRepository: Repository<Province>,
    ) {}
  create(createProvinceDto: CreateProvinceDto) {
    const floor = this.provinceRepository.create(createProvinceDto);
    return this.provinceRepository.save(floor);
  }

  findAll() {
    return this.provinceRepository.find();
  }

  async findOne(id: number) {
    const pro = await this.provinceRepository.findOne({ where: { id : id } });
    if (!pro) throw new NotFoundException(`Floor ${id} not found`);
    return pro;  }

  async update(id: number, updateProvinceDto: UpdateProvinceDto) {
    await this.provinceRepository.update(id, updateProvinceDto);
    const updated = await this.findOne(id);
    return updated;
  }

  async remove(id: number) {
    const result = await this.provinceRepository.delete(id);
    if (result.affected === 0)
      throw new NotFoundException(`Floor ${id} not found`);
  }
}
