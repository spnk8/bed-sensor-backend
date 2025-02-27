export class Patient {
  id: number;
  bedID: number;
  roomID: number;
  departmentID: number;
  name: string;
  birthDate: Date;
  admitDate: Date;
  status: 0 | 1;
  telFam: string;
  image: string;
  condition: 1 | 2 | 3 | 4 | 5;
  sex: 'F' | 'M';
  remark: string | null;
<<<<<<< HEAD
  oxygen: number;
  heartRate: number;
  created_date: Date;
  updated_date: Date;
=======
  status: string;
  birthdate: string;
  admindate: string;
  room: string | null;
  disease: string | null;
  department: string | null;
  pic: string | null;
  created_date: string;
  updated_date: string;
>>>>>>> 36ae5dec6f6c0768f23aa12a709db94cf0f2ab93
}
