import {
  Body,
  Controller,
  Get,
  HttpCode,
  HttpStatus,
  Post,
  UseGuards,
} from '@nestjs/common';
import { AuthGuard } from './auth.guard';
import { AuthService } from './auth.service';
import { AuthUser } from './AuthUser';

interface JwtPayload {
  sub: number;
  user_name: string;
  iat?: number;
  exp?: number;
}

@Controller('auth')
export class AuthController {
  constructor(private authService: AuthService) {}

  @HttpCode(HttpStatus.OK)
  @Post('login')
  signIn(@Body() signInDto: Record<string, any>) {
    return this.authService.signIn(signInDto.user_name, signInDto.user_password);
  }

  @UseGuards(AuthGuard)
  @Get('profile')
  getProfile(@AuthUser() user: JwtPayload) {
    return user;
  }
}
