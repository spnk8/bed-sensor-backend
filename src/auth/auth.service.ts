import {
  ForbiddenException,
  HttpException,
  HttpStatus,
  Injectable,
  UnauthorizedException,
} from '@nestjs/common';
import { UsersService } from 'src/user/users.service';
import { JwtService } from '@nestjs/jwt';
import * as bcrypt from 'bcryptjs';

@Injectable()
export class AuthService {
  constructor(
    private usersService: UsersService,
    private jwtService: JwtService,
  ) {}

  async signIn(
    user_name: string,
    user_password: string,
  ): Promise<{ access_token: string; data: any }> {
    console.log('Login attempt for user:', user_name);

    const user = await this.usersService.getUserByUsername(user_name);
    if (!user || !user.user_password) {
      console.log('User not found or no password:', user_name);
      throw new HttpException(
        {
          status: HttpStatus.UNAUTHORIZED,
          errorType: 'invalid_credentials',
          message: 'Invalid credentials',
        },
        HttpStatus.UNAUTHORIZED,
      );
    }
    if (!user.status) {
      console.log('User is inactive:', user_name);
      throw new HttpException(
        {
          status: HttpStatus.FORBIDDEN,
          errorType: 403,
          message: 'User is inactive',
        },
        HttpStatus.FORBIDDEN,
      );
    }

    console.log('User found, checking password...');
    console.log('Password hash:', user.user_password.substring(0, 20) + '...');

    const isPasswordValid = await bcrypt.compare(
      user_password,
      user.user_password,
    );

    console.log('Password valid:', isPasswordValid);

    if (!isPasswordValid) {
      console.log('Invalid password for user:', user_name);
      throw new HttpException(
        {
          status: HttpStatus.UNAUTHORIZED,
          errorType: 401,
          message: 'Invalid password',
        },
        HttpStatus.UNAUTHORIZED,
      );
    }

    console.log('Login successful for user:', user_name);
    const payload = { sub: user.id, user_name: user.user_name };

    const userResponse = {
      id: user.id,
      profile_id: user.profile_id,
      sites_id: user.sites_id,
      user_name: user.user_name,
      name: user.name,
      last_name: user.last_name,
      build_id: user.build_id,
      status: user.status,
      role_id: user.role_id,
      floor_id: user.floor_id,
      roles_code: user.roles_code,
      department_id: user.department_id,
    };

    return {
      access_token: await this.jwtService.signAsync(payload),
      data: userResponse,
    };
  }
}
