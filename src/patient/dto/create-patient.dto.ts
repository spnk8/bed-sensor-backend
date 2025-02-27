export class CreatePatientDto {
  bedID: number;
  roomID: number;
  departmentID: number;
  name: string;
<<<<<<< HEAD
  birthDate: Date;
  admitDate: Date;
  status: 0 | 1;
  telFam: string;
  image: string;
  condition: 1 | 2 | 3 | 4 | 5;
  sex: 'F' | 'M';
  remark: string | null;
  oxygen: number;
  heartRate: number;
  created_date: Date;
  updated_date: Date;
=======
  sex: string;
  remark: string | null;
  status: string;
  birthdate: string;
  admindate: string;
  room:string| null ;
  disease:string| null ;
  department:string| null ;
  pic:string| null ;
  created_date:string;
  updated_date:string;
>>>>>>> 36ae5dec6f6c0768f23aa12a709db94cf0f2ab93
}
