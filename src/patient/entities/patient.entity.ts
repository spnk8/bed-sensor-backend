export class Patient {
  id: number;
  bedID: number;
  roomID: number;
  departmentID: number;
  name: string;
  birthDate: Date;
  admitDate: Date;
  status: '0' | '1';
  telFam: string;
  image: string;
  condition: '1' | '2' | '3' | '4' | '5';
  sex: 'F' | 'M';
  remark: string | null;
  oxygen: number;
  heartRate: number;
  created_date: Date;
  updated_date: Date;
}
