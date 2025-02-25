import { Injectable, NotFoundException } from '@nestjs/common';
import { User } from './entities/user.entity';
import { CreateUserDto } from './dto/create-user.dto';
import { UpdateUserDto } from './dto/update-user.dto';

@Injectable()
export class UsersService {
  private users: User[] = [
    {
      id: 51,
      "role_id": 2,
          "department_id": 4,
      name: 'admin1',
      email: 'first',
      password: '1234',
      tel: '0808888080',
      "created_date": "0000-00-00 00:00:00",
      "updated_date": "0000-00-00 00:00:00"
    },
    {
      id: 52,
      "role_id": 1,
          "department_id": 4,
      name: 'admin2',
      email: 'boat',
      password: '1234',
      tel: '1111111111',
                "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
    },
      {
          "id": 1,
          "role_id": 2,
          "department_id": 4,
          "name": "Tobey Clardge",
          "tel": "5406237924",
          "email": "drubes0@princeton.edu",
          "password": "sA5~1jB5&A68}9Nf",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 2,
          "role_id": 2,
          "department_id": 4,
          "name": "Ferne Stockwell",
          "tel": "3845364345",
          "email": "sphilipot1@slate.com",
          "password": "sR4*E$2Gczh",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 3,
          "role_id": 2,
          "department_id": 8,
          "name": "Natalee Graysmark",
          "tel": "3449432524",
          "email": "rphillipps2@ft.com",
          "password": "nP7{|En|oF?E9v~R",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 4,
          "role_id": 1,
          "department_id": 2,
          "name": "Casey Iiannoni",
          "tel": "1076396722",
          "email": "jtrewhitt3@domainmarket.com",
          "password": "fU9)_PqnQ8L",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 5,
          "role_id": 1,
          "department_id": 1,
          "name": "Olwen Crutchley",
          "tel": "7076954000",
          "email": "bwhistlecroft4@google.pl",
          "password": "sS1$Wb?|w",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 6,
          "role_id": 1,
          "department_id": 3,
          "name": "Celestina Dassindale",
          "tel": "8481812697",
          "email": "sfelix5@time.com",
          "password": "uE9|)Se,(",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 7,
          "role_id": 1,
          "department_id": 3,
          "name": "Aarika Marsh",
          "tel": "2565407270",
          "email": "jeyer6@state.gov",
          "password": "jX5<Un~>fp@",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 8,
          "role_id": 1,
          "department_id": 8,
          "name": "Fraze Wastell",
          "tel": "9578509576",
          "email": "bpoe7@boston.com",
          "password": "dB7@J9s@dP",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 9,
          "role_id": 2,
          "department_id": 3,
          "name": "Fiorenze Purcer",
          "tel": "9192605427",
          "email": "givanikhin8@friendfeed.com",
          "password": "vB0#/NJ`",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 10,
          "role_id": 2,
          "department_id": 7,
          "name": "Amelina Dows",
          "tel": "7526370676",
          "email": "pduffield9@jimdo.com",
          "password": "oF1'gs0iwX",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 11,
          "role_id": 2,
          "department_id": 2,
          "name": "Yuri Adderley",
          "tel": "9609534845",
          "email": "fdarea@51.la",
          "password": "xK1/eXJ~MP?80@y",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 12,
          "role_id": 1,
          "department_id": 7,
          "name": "Henri Chalfont",
          "tel": "3099197811",
          "email": "bedgingtonb@dropbox.com",
          "password": "pK8#6>WR0>!G,",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 13,
          "role_id": 1,
          "department_id": 9,
          "name": "Wendel Henderson",
          "tel": "2532218501",
          "email": "bgibbesonc@vkontakte.ru",
          "password": "rH5>OfLa2",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 14,
          "role_id": 1,
          "department_id": 1,
          "name": "Chris Flanne",
          "tel": "9232026315",
          "email": "jbealed@salon.com",
          "password": "dC8&.z6Cpr|mb",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 15,
          "role_id": 2,
          "department_id": 5,
          "name": "Shermy Ornils",
          "tel": "7544446867",
          "email": "bgilpine@alibaba.com",
          "password": "uO2\",lcXR}pva*",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 16,
          "role_id": 1,
          "department_id": 4,
          "name": "Emmery Maggorini",
          "tel": "3172267621",
          "email": "kaitchesonf@hud.gov",
          "password": "rD3|lgiU\"5UQ",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 17,
          "role_id": 2,
          "department_id": 4,
          "name": "Quintina Streets",
          "tel": "7231608149",
          "email": "rmouserg@soundcloud.com",
          "password": "uH7~mUThPW7j~B6",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 18,
          "role_id": 1,
          "department_id": 8,
          "name": "Manda Shillitoe",
          "tel": "9326578979",
          "email": "rnormanth@smh.com.au",
          "password": "oR5}qoRZF",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 19,
          "role_id": 1,
          "department_id": 3,
          "name": "Kali Faichney",
          "tel": "9484717488",
          "email": "wbagnalli@themeforest.net",
          "password": "hF9$DvCVju!Si",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 20,
          "role_id": 1,
          "department_id": 3,
          "name": "Christophe Birwhistle",
          "tel": "9747197565",
          "email": "awildsj@foxnews.com",
          "password": "nK5)m7(d}JdBg5",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 21,
          "role_id": 1,
          "department_id": 6,
          "name": "Oby Twinberrow",
          "tel": "9559968592",
          "email": "fkemmk@phpbb.com",
          "password": "oA9%idQZr{)",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 22,
          "role_id": 1,
          "department_id": 7,
          "name": "Valentine McPheat",
          "tel": "7579453527",
          "email": "sflaubertl@163.com",
          "password": "pJ5!TJxC",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 23,
          "role_id": 1,
          "department_id": 3,
          "name": "Barbabra Gillespie",
          "tel": "2792237601",
          "email": "zlabanm@cargocollective.com",
          "password": "zT6\\<\"/,mG4Z19",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 24,
          "role_id": 2,
          "department_id": 5,
          "name": "Jackelyn Barbey",
          "tel": "5332295847",
          "email": "lhandslipn@google.com",
          "password": "bB2>rc?7vIeNM0?",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 25,
          "role_id": 2,
          "department_id": 8,
          "name": "Wilhelmina Gallego",
          "tel": "2036864972",
          "email": "nruppeleo@wordpress.com",
          "password": "dZ5\\/VE=Qa",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 26,
          "role_id": 2,
          "department_id": 3,
          "name": "Beatriz Cragoe",
          "tel": "7452180815",
          "email": "bdillingerp@wikispaces.com",
          "password": "xD1,Em(xq0YKlm/",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 27,
          "role_id": 1,
          "department_id": 7,
          "name": "Nettie Wallman",
          "tel": "9152058430",
          "email": "hchessonq@networksolutions.com",
          "password": "zE6?3MNI\".!*O",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 28,
          "role_id": 1,
          "department_id": 4,
          "name": "Evaleen Leftridge",
          "tel": "8983343520",
          "email": "ncarletr@phpbb.com",
          "password": "uE0\\4ABV/ada1<Wu",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 29,
          "role_id": 1,
          "department_id": 3,
          "name": "Shannon Jakoub",
          "tel": "6895062938",
          "email": "rhaineys@uol.com.br",
          "password": "vK9.OOZkPKl",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 30,
          "role_id": 2,
          "department_id": 5,
          "name": "Ethelin O'Connell",
          "tel": "3715434908",
          "email": "charsentt@bigcartel.com",
          "password": "dC7$<9x&$B%Z+",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 31,
          "role_id": 1,
          "department_id": 6,
          "name": "Waneta Reap",
          "tel": "3041811454",
          "email": "nbillinghamu@yellowbook.com",
          "password": "vK0)XZSk9q%j?sL2",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 32,
          "role_id": 2,
          "department_id": 3,
          "name": "Reggis Wintringham",
          "tel": "3371503269",
          "email": "mfraylingv@livejournal.com",
          "password": "xM7!1eUjQd,`'",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 33,
          "role_id": 1,
          "department_id": 5,
          "name": "Cornie Burmaster",
          "tel": "4954984652",
          "email": "mdeverillew@shutterfly.com",
          "password": "zN7<\"%Cc<$wRQYO",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 34,
          "role_id": 2,
          "department_id": 3,
          "name": "Ginni MacGettigen",
          "tel": "6331828176",
          "email": "eashfordx@phoca.cz",
          "password": "eS1+dnRz#6kx8Z",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 35,
          "role_id": 2,
          "department_id": 2,
          "name": "Catharina Lukianovich",
          "tel": "6236996239",
          "email": "pstannahy@51.la",
          "password": "hE6>qxXqqsZD<FWy",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 36,
          "role_id": 1,
          "department_id": 1,
          "name": "Kore Climar",
          "tel": "5332151823",
          "email": "zmacalasterz@ox.ac.uk",
          "password": "dK1((\"@e2{9",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 37,
          "role_id": 1,
          "department_id": 6,
          "name": "Dory Graffin",
          "tel": "8939495986",
          "email": "lorcott10@archive.org",
          "password": "qH4<h_y>F",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 38,
          "role_id": 2,
          "department_id": 2,
          "name": "Susi Woodroff",
          "tel": "7639256170",
          "email": "dtew11@biblegateway.com",
          "password": "pM5/Y~MEmAD",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 39,
          "role_id": 2,
          "department_id": 5,
          "name": "Loree Ableson",
          "tel": "7644070536",
          "email": "minsoll12@spotify.com",
          "password": "xE8_|>dv`I",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 40,
          "role_id": 1,
          "department_id": 10,
          "name": "Gerick Peerman",
          "tel": "6845754137",
          "email": "pazam13@com.com",
          "password": "nY2/HEv|",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 41,
          "role_id": 1,
          "department_id": 3,
          "name": "Jade Vause",
          "tel": "6228012456",
          "email": "djunkison14@prnewswire.com",
          "password": "eR3{/BTxZ1VMi",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 42,
          "role_id": 1,
          "department_id": 6,
          "name": "Carine Taffee",
          "tel": "6489096186",
          "email": "bthurley15@mashable.com",
          "password": "lF3@Si@Dm'1.?A",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 43,
          "role_id": 2,
          "department_id": 10,
          "name": "Berny Byway",
          "tel": "1366076231",
          "email": "vbeale16@mozilla.org",
          "password": "xQ1%*kOZ0\"",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 44,
          "role_id": 1,
          "department_id": 3,
          "name": "Robinia Passler",
          "tel": "4502381683",
          "email": "crosina17@furl.net",
          "password": "eQ4!k<Vk",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 45,
          "role_id": 2,
          "department_id": 7,
          "name": "Belle Epelett",
          "tel": "4715514512",
          "email": "cleggott18@bloglovin.com",
          "password": "cM0.3lxP,u",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 46,
          "role_id": 1,
          "department_id": 1,
          "name": "Laurie Tantrum",
          "tel": "8952305877",
          "email": "miley19@wunderground.com",
          "password": "xP8'{lmU)",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 47,
          "role_id": 2,
          "department_id": 3,
          "name": "Curt Asel",
          "tel": "5555527939",
          "email": "twhatham1a@buzzfeed.com",
          "password": "wG6>ExCNz",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 48,
          "role_id": 1,
          "department_id": 8,
          "name": "Bellanca Hauck",
          "tel": "4516924653",
          "email": "rharrington1b@merriam-webster.com",
          "password": "vT2,g%'OC",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 49,
          "role_id": 2,
          "department_id": 8,
          "name": "Jessamine Attenbarrow",
          "tel": "3228516229",
          "email": "lconnar1c@mashable.com",
          "password": "eX3/9SIbqq=RC#pi",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      },
      {
          "id": 50,
          "role_id": 2,
          "department_id": 4,
          "name": "Dorian Haugg",
          "tel": "8356932011",
          "email": "htumioto1d@devhub.com",
          "password": "dG2#AVKxX",
          "created_date": "0000-00-00 00:00:00",
          "updated_date": "0000-00-00 00:00:00"
      }
  
  ];

  createUser(createUserDto: CreateUserDto): User {
    const newUser: User = {
      id: this.users.length + 1,
      ...createUserDto,
    };
    this.users.push(newUser);
    return newUser;
  }

  getAllUsers(): User[] {
    return this.users;
  }

  getUserById(id: number): User {
    const user = this.users.find((user) => user.id === id);
    if (!user) {
      throw new Error(`User with id ${id} not found`);
    }
    return user;
  }

  updateUser(id: number, updateUserDto: UpdateUserDto): User {
    const user = this.getUserById(id);
    if (!user) {
      throw new Error(`User with id ${id} not found`);
    }
    Object.assign(user, updateUserDto);
    return user;
  }

  deleteUser(id: number): boolean {
    const index = this.users.findIndex((user) => user.id === id);
    if (index === -1) {
      throw new NotFoundException(`User with id ${id} not found`);
    }
    this.users.splice(index, 1);
    return true;
  }
}
