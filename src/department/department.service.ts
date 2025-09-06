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

  // สร้าง Department ใหม่
  async create(dto: CreateDepartmentDto) {
    // 1. บันทึก department
    const department = this.departmentRepo.create({
      name: dto.department_name,
    });
    const savedDept = await this.departmentRepo.save(department);

    // 2. Mapping building/floor
    const mappings = (dto.mappings || []).map(m =>
      this.departmentBuildingRepo.create({
        department: { id: savedDept.id }, // แทน department_id
        building: { id: m.building_id },  // แทน building_id
        floor: m.floor_id ? { id: m.floor_id } : undefined, // floor เป็น optional
      }),
    );

    if (mappings.length > 0) {
      await this.departmentBuildingRepo.save(mappings);
    }

    return await this.departmentRepo.findOne({
      where: { id: savedDept.id },
      relations: ['departmentBuildings', 'departmentBuildings.building', 'departmentBuildings.floor'],
    });
  }

  // ดึง Department ทั้งหมด
  async findAll() {
    const depts = await this.departmentRepo.find({
      relations: ['departmentBuildings', 'departmentBuildings.building', 'departmentBuildings.floor'],
    });

    return depts.map(d => ({
      id: d.id,
      name: d.name,
      departmentBuildings: d.departmentBuildings?.map(db => ({
        id: db.id,
        building: db.building ? { id: db.building.id, build_name: db.building.build_name } : { id: 0, build_name: '-' },
        floor: db.floor ? { id: db.floor.id, floor_name: db.floor.floor_name } : { id: 0, floor_name: '-' },
      })) || [],
    }));
  }

  // ดึง Department ตาม id
  async findOne(id: number) {
    return this.departmentRepo.findOne({
      where: { id },
      relations: ['departmentBuildings', 'departmentBuildings.building', 'departmentBuildings.floor'],
    });
  }

  // อัปเดต Department
  async update(id: number, dto: UpdateDepartmentDto) {
    if (dto.department_name) {
      await this.departmentRepo.update(id, { name: dto.department_name });
    }

    // ลบ mapping เดิมทั้งหมด
    await this.departmentBuildingRepo.delete({ department_id: id });

    // สร้าง mapping ใหม่
  const mappings = (dto.mappings || []).map(m =>
    this.departmentBuildingRepo.create({
      department: { id }, 
      building: { id: m.building_id }, 
      floor: m.floor_id ? { id: m.floor_id } : undefined,
    }),
  );

    if (mappings.length > 0) {
      await this.departmentBuildingRepo.save(mappings);
    }

    return this.findOne(id);
  }

  // ลบ Department
  async remove(id: number) {
    await this.departmentBuildingRepo.delete({ department_id: id });
    return this.departmentRepo.delete(id);
  }
}
