import { Injectable, UnauthorizedException } from '@nestjs/common';
import { UsersService } from 'src/user/users.service';
import { JwtService } from '@nestjs/jwt';
import { User } from 'src/user/entities/user.entity';

@Injectable()
export class AuthService {
  constructor(
    private usersService: UsersService,
    private jwtService: JwtService,
  ) {}

  async signIn(
    username: string,
    pass: string,
  ): Promise<{ access_token: string; data: User }> {
    const user = await this.usersService.getUserByEmail(username);
    if (user?.user_password !== pass) {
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
