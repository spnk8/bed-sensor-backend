import { Injectable, NotFoundException } from '@nestjs/common';
import { User } from './entities/user.entity';
import { CreateUserDto } from './dto/create-user.dto';
import { UpdateUserDto } from './dto/update-user.dto';
import { InjectRepository } from '@nestjs/typeorm';
import { IsNull, Repository } from 'typeorm';
import * as bcrypt from 'bcrypt';

@Injectable()
export class UsersService {
  private readonly users = [
    {
      id: 1,
      role_id: 2,
      department_id: 4,
      name: 'admin1',
      email: 'first',
      password: '1234',
      tel: '0808888080',
      created_date: '0000-00-00 00:00:00',
      updated_date: '0000-00-00 00:00:00',
    },
    {
      id: 2,
      role_id: 1,
      department_id: 4,
      name: 'admin2',
      email: 'boat',
      password: '1234',
      tel: '1111111111',
      created_date: '0000-00-00 00:00:00',
      updated_date: '0000-00-00 00:00:00',
    },
    {
      id: 3,
      role_id: 2,
      department_id: 4,
      name: 'Joy',
      tel: '5406237924',
      email: 'user',
      password: '1234',
      created_date: '0000-00-00 00:00:00',
      updated_date: '0000-00-00 00:00:00',
    },
  ];
  constructor (
    @InjectRepository(User)
    private  usersRepository: Repository<User>,
  ) {}

  async createUser(createUserDto: CreateUserDto):Promise<User>{
    const saltOrRounds = 10;
    const password = createUserDto.user_password
    createUserDto.user_password = await bcrypt.hash(password,saltOrRounds)
    console.log(createUserDto)
    return this.usersRepository.save(createUserDto)
  }

  // createUser(createUserDto: CreateUserDto): User {
  //   const newUser: User = {
  //     id: this.users.length + 1,
  //     ...createUserDto,
  //   };
  //   this.users.push(newUser);
  //   return newUser;
  // }

  getAllUsers(): Promise<User[]> {
    return this.usersRepository.find();
  }
  // getAllUsers(): User[] {
  //   return this.users;
  // }
  getUserById(id: number): Promise<User | null> {
    const user = this.usersRepository.findOneBy({id:id});
    if (!user) {
      throw new Error(`User with id ${id} not found`);
    }
    return user;
  }
  // getUserById(id: number): User {
  //   const user = this.users.find((user) => user.id === id);
  //   if (!user) {
  //     throw new Error(`User with id ${id} not found`);
  //   }
  //   return user;
  // }
  async getUserByUsername(username: string) {
    const user = this.usersRepository.findOneBy({user_name:username});
    if (!user) {
      throw new Error(`User with id ${username} not found`);
    }
    return user;
  }
  // async getUserByEmail(email: string): Promise<User> {
  //   const user = this.users.find((user) => user.email === email);
  //   if (!user) {
  //     throw new NotFoundException(`User with email ${email} not found`);
  //   }
  //   return Promise.resolve(user);
  // }
  updateUser(id: number, updateUserDto: UpdateUserDto) {
    return this.usersRepository.update(id,updateUserDto);
  }

  // updateUser(id: number, updateUserDto: UpdateUserDto): User {
  //   const user = this.getUserById(id);
  //   if (!user) {
  //     throw new Error(`User with id ${id} not found`);
  //   }
  //   Object.assign(user, updateUserDto);
  //   return user;
  // }
  async deleteUser(id: number){
    const user = await this.usersRepository.findOneBy({ id: id });
    if (!user) {
        throw new Error(`User with id ${id} not found`);
    }
    return this.usersRepository.remove(user);
  }
  
  // deleteUser(id: number): boolean {
  //   const index = this.users.findIndex((user) => user.id === id);
  //   if (index === -1) {
  //     throw new NotFoundException(`User with id ${id} not found`);
  //   }
  //   this.users.splice(index, 1);
  //   return true;
  // }
}
