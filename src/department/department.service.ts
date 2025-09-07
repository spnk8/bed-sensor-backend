import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Department } from './entities/department.entity';
import { DepartmentBuilding } from 'src/department_building/entities/department-building.entity';
import { CreateDepartmentDto } from './dto/create-department.dto';
import { UpdateDepartmentDto } from './dto/update-department.dto';

@Injectable()
export class DepartmentService {
  constructor(
    @InjectRepository(Department)
    private readonly departmentRepo: Repository<Department>,

    @InjectRepository(DepartmentBuilding)
    private readonly departmentBuildingRepo: Repository<DepartmentBuilding>,
  ) {}

  async create(dto: CreateDepartmentDto) {
    // 1. บันทึก department
    const department = this.departmentRepo.create({
      name: dto.department_name,
    });
    const savedDept = await this.departmentRepo.save(department);

    // 2. Mapping building/floor
    const mappings = dto.building_ids.flatMap((buildingId) =>
      dto.floor_ids.map((floorId) =>
        this.departmentBuildingRepo.create({
          department_id: savedDept.id,
          building_id: buildingId,
          floor_id: floorId,
        }),
      ),
    );

    await this.departmentBuildingRepo.save(mappings);

    return await this.departmentRepo.findOne({
      where: { id: savedDept.id },
      relations: [
        'departmentBuildings',
        'departmentBuildings.building',
        'departmentBuildings.floor',
      ],
    });
  }

  async findAll() {
    return this.departmentRepo.find({
      relations: [
        'departmentBuildings',
        'departmentBuildings.building',
        'departmentBuildings.floor',
      ],
    });
  }

  async findOne(id: number) {
    return this.departmentRepo.findOne({
      where: { id },
      relations: [
        'departmentBuildings',
        'departmentBuildings.building',
        'departmentBuildings.floor',
      ],
    });
  }

  async update(id: number, dto: UpdateDepartmentDto) {
    await this.departmentRepo.update(id, { name: dto.department_name });

    // clear mapping เดิม
    await this.departmentBuildingRepo.delete({ department_id: id });

    const buildingIds = dto.building_ids ?? [];
    const floorIds = dto.floor_ids ?? [];
    const mappings = buildingIds.flatMap((buildingId) =>
      floorIds.map((floorId) =>
        this.departmentBuildingRepo.create({
          department_id: id,
          building_id: buildingId,
          floor_id: floorId,
        }),
      ),
    );

    if (mappings.length > 0) {
      await this.departmentBuildingRepo.save(mappings);
    }

    return this.findOne(id);
  }

  async remove(id: number) {
    await this.departmentBuildingRepo.delete({ department_id: id });
    return this.departmentRepo.delete(id);
  }
}
