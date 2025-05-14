import { Injectable, UnauthorizedException } from '@nestjs/common';
import { UsersService } from 'src/user/users.service';
import { JwtService } from '@nestjs/jwt';
import { User } from 'src/user/entities/user.entity';
import * as bcrypt from 'bcrypt';

@Injectable()
export class AuthService {
  constructor(
    private usersService: UsersService,
    private jwtService: JwtService,
  ) {}
// await bcrypt.compare(pass, user?.password) == false
async signIn(
  email: string,
  pass: string,
): Promise<{ access_token: string; data: User }> {
  const user = await this.usersService.getUserByEmail(email);
  console.log(user)
  if (!user || !user.password) {
    throw new UnauthorizedException('Invalid credentials');
  }

  const isPasswordValid = await bcrypt.compare(pass, user.password);
  if (!isPasswordValid) {
    throw new UnauthorizedException('Invalid credentials');
  }
  const payload = { sub: user.id, email: user.email };
  return {
    access_token: await this.jwtService.signAsync(payload),
    data: user,
  };
}
}





