import { Injectable, NotFoundException } from '@nestjs/common';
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

  // สร้าง Department ใหม่ พร้อม mapping
  async create(dto: CreateDepartmentDto): Promise<Department> {
    const department = this.departmentRepo.create({
      name: dto.department_name,
    });
    const savedDept = await this.departmentRepo.save(department);

    const mappings = (dto.mappings || []).map((m) =>
      this.departmentBuildingRepo.create({
        department: savedDept,
        building: { id: m.building_id },
        floor: m.floor_id ? { id: m.floor_id } : undefined,
      }),
    );

    if (mappings.length > 0) {
      await this.departmentBuildingRepo.save(mappings);
    }

    const dept = await this.findOne(savedDept.id);
    if (!dept) throw new NotFoundException('Department not found after create');
    return dept;
  }

  // ดึง Department ทั้งหมด
  async findAll(): Promise<Department[]> {
    return this.departmentRepo.find({
      relations: [
        'departmentBuildings',
        'departmentBuildings.building',
        'departmentBuildings.floor',
      ],
    });
  }

  // ดึง Department ตาม id
  async findOne(id: number): Promise<Department> {
    const dept = await this.departmentRepo.findOne({
      where: { id },
      relations: [
        'departmentBuildings',
        'departmentBuildings.building',
        'departmentBuildings.floor',
      ],
    });
    if (!dept)
      throw new NotFoundException(`Department with id ${id} not found`);
    return dept;
  }

  // update department พร้อม mapping
  async update(id: number, dto: UpdateDepartmentDto): Promise<Department> {
    // const dept = await this.findOne(id); // ตรวจสอบว่ามี dept หรือไม่

    // if (dto.department_name) {
    //   dept.name = dto.department_name;
    //   await this.departmentRepo.save(dept);
    // }

    // // clear mapping เดิม
    // await this.departmentBuildingRepo.delete({ department_id: id });

    // const buildingIds = dto.building_ids ?? [];
    // const floorIds = dto.floor_ids ?? [];
    // const mappings = buildingIds.flatMap((buildingId) =>
    //   floorIds.map((floorId) =>
    //     this.departmentBuildingRepo.create({
    //       department_id: id,
    //       building_id: buildingId,
    //       floor_id: floorId,
    //     }),
    //   ),
    // );

    // if (mappings.length > 0) {
    //   await this.departmentBuildingRepo.save(mappings);
    // }   มันรันไม่ได้ คอมเม้นท์ไว้ก่อน
    console.log('Updating department with data:', dto);
    return this.findOne(id);
  }

  // ลบ Department พร้อม mapping
  async remove(id: number): Promise<void> {
    await this.departmentBuildingRepo.delete({ department: { id } });
    await this.departmentRepo.delete(id);
    return; // ให้ตรงกับ void
  }
}
