import { Injectable, UnauthorizedException } from '@nestjs/common';
import { UsersService } from 'src/user/users.service';
import { JwtService } from '@nestjs/jwt';
import { User } from 'src/user/entities/user.entity';
//import * as bcrypt from 'bcrypt';

@Injectable()
export class AuthService {
  constructor(
    private usersService: UsersService,
    private jwtService: JwtService,
  ) {}
  // await bcrypt.compare(pass, user?.password) == false
  // async signIn(
  //   user_name: string,
  //   user_password: string,
  // ): Promise<{ access_token: string; data: User }> {
  //   const user = await this.usersService.getUserByUsername(user_name);
  //   if (!user || !user.user_password) {
  //     throw new UnauthorizedException('Invalid credentials');
  //   }

  //   const isPasswordValid = await bcrypt.compare(
  //     user_password,
  //     user.user_password,
  //   );
  //   if (!isPasswordValid) {
  //     throw new UnauthorizedException('Invalid credentials');
  //   }
  //   const payload = { sub: user.id, user_name: user.user_name };
  //   return {
  //     access_token: await this.jwtService.signAsync(payload),
  //     data: user,
  //   };
  // }

  async signIn(
    username: string,
    password: string,
  ): Promise<{ access_token: string; data: User }> {
    console.log('Username IN', username);
    const user = await this.usersService.getUserByUsername(username);
    if (user?.user_password !== password) {
      throw new UnauthorizedException();
    }
    const payload = { sub: user.id, username: user.user_name };
    console.log('sucessfully to login');
    return {
      access_token: await this.jwtService.signAsync(payload),
      data: user,
    };
  }
}

