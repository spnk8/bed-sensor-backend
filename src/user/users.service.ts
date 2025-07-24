import { Injectable } from '@nestjs/common';
import { User } from './entities/user.entity';
import { CreateUserDto } from './dto/create-user.dto';
import { UpdateUserDto } from './dto/update-user.dto';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import * as bcrypt from 'bcryptjs';

@Injectable()
export class UsersService {
  constructor(
    @InjectRepository(User)
    private usersRepository: Repository<User>,
  ) {}

  private async hashPassword(password: string): Promise<string> {
    const saltRounds = 10;
    return await bcrypt.hash(password, saltRounds);
  }

  // Method to migrate existing plain text passwords to hashed passwords
  async migrateExistingPasswords(): Promise<void> {
    const users = await this.usersRepository.find();
    
    for (const user of users) {
      // Check if password is already hashed (bcrypt hashes start with $2b$)
      if (user.user_password && !user.user_password.startsWith('$2b$')) {
        console.log(`Migrating password for user: ${user.user_name}`);
        const hashedPassword = await this.hashPassword(user.user_password);
        await this.usersRepository.update(user.id, {
          user_password: hashedPassword,
        });
      }
    }
    console.log('Password migration completed');
  }

  async createUser(createUserDto: CreateUserDto): Promise<User> {
    // Hash the password before saving
    if (createUserDto.user_password) {
      createUserDto.user_password = await this.hashPassword(
        createUserDto.user_password,
      );
    }
    return this.usersRepository.save(createUserDto);
  }

  getAllUsers(): Promise<User[]> {
    return this.usersRepository.find();
  }
  async getUserById(id: number): Promise<User | null> {
    const user = await this.usersRepository.findOneBy({ id: id });
    if (!user) {
      throw new Error(`User with id ${id} not found`);
    }
    return user;
  }

  async getUserByUsername(username: string) {
    console.log(username);
    const user = await this.usersRepository.findOneBy({ user_name: username });
    if (!user) {
      throw new Error(`User with id ${username} not found`);
    }
    console.log(user.user_name);
    return user;
  }
  async updateUser(id: number, updateUserDto: UpdateUserDto) {
    // Hash the password if it's being updated
    if (updateUserDto.user_password) {
      updateUserDto.user_password = await this.hashPassword(
        updateUserDto.user_password,
      );
    }
    return this.usersRepository.update(id, updateUserDto);
  }

  async deleteUser(id: number) {
    const user = await this.usersRepository.findOneBy({ id: id });
    if (!user) {
      throw new Error(`User with id ${id} not found`);
    }
    return this.usersRepository.remove(user);
  }
}
