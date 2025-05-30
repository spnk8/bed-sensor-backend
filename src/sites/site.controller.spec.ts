import { Test, TestingModule } from '@nestjs/testing';
import { SiteController } from './site.controller';
import { SiteService } from './site.service';
import { CreateSiteDto } from './dto/create-site.dto';
import { UpdateSiteDto } from './dto/update-site.dto';

describe('SiteController', () => {
  let controller: SiteController;
  let service: SiteService;

  const mockSiteService = {
    create: jest.fn((dto) => ({ id: 1, ...dto })),
    findAll: jest.fn(() => []),
    findOne: jest.fn((id) => ({ id })),
    update: jest.fn((id, dto) => ({ id, ...dto })),
    remove: jest.fn((id) => undefined),
  };

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [SiteController],
      providers: [
        {
          provide: SiteService,
          useValue: mockSiteService,
        },
      ],
    }).compile();

    controller = module.get<SiteController>(SiteController);
    service = module.get<SiteService>(SiteService);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });

  it('should create a site', () => {
    const dto: CreateSiteDto = {
      sites_name: 'Test Site',
      lat: 13.123456,
      lng: 100.123456,
      address: '123 Main St',
      sites_type_id: 1,
      prov_id: 1,
      site_global: 'GLOBAL-001',
    };
    expect(controller.create(dto)).toEqual({ id: 1, ...dto });
    expect(service.create).toHaveBeenCalledWith(dto);
  });

  it('should return all sites', () => {
    expect(controller.findAll()).toEqual([]);
    expect(service.findAll).toHaveBeenCalled();
  });

  it('should get one site', () => {
    expect(controller.findOne(1)).toEqual({ id: 1 });
    expect(service.findOne).toHaveBeenCalledWith(1);
  });

  it('should update a site', () => {
    const dto: UpdateSiteDto = { sites_name: 'Updated Site' };
    expect(controller.update(1, dto)).toEqual({ id: 1, ...dto });
    expect(service.update).toHaveBeenCalledWith(1, dto);
  });

  it('should remove a site', () => {
    expect(controller.remove(1)).toBeUndefined();
    expect(service.remove).toHaveBeenCalledWith(1);
  });
});
