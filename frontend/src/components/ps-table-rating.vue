<template v-if="users">
  <h1>SushiDriver Champions</h1>
  <div class="ps-table-rating" >
    <table v-if="users.length">
      <thead>
        <tr>
          <th style="width: 19%;" class="idTh">
            ID
          </th>
          <th style="width: 49%;" class="nameTh">
            Name
          </th>
          <th style="width: 29%;">
            Score
          </th>
        </tr>
      </thead>
      <tbody class="bodyTable" >
        <tr class="rowTable" v-for="(user, id) in users" :key="id" >
          <td class="idTable" :class="getColor(id)">{{ id+1 }}</td>
          <td class="nameTable"> {{ user.Name }}
            
            
          </td>
          <td class="ageTable"> {{ user.Score }}</td>
        </tr>
      </tbody>
    </table>
  </div>
</template>

<script>
import axios from 'axios';

export default {
  name: 'ps-table-rating',
  components: {},
  props: {},
  data() {
    return {
      users: [],
      topUsers: []
    }
  },
  mounted() {
    axios.get('http://localhost:4000/users', {
      params: {
      limit: 10
     }
    })
    .then((response) => {
      this.users = response.data;
      this.topUsers = response.data.slice(0, 3);
    setInterval(() => {
      
      this.topUsers.forEach((topUser, index) => {
        const place = index + 1;
         axios.post('http://localhost:4000/promocodes/',{
       idUser: topUser.id,
       code: this.generateCode(),
       Procent: this.getProcent(place)
   })
   //если запрос успешен, то возвращает все данные пользователя в хранилище и отправляет на страницу профиля
    .then(() => {
   
      
     })
      });
      
  }, 30000);
    })
    setInterval(() => {
       axios.get('http://localhost:4000/users', {
      params: {
      limit: 10
     }
    })
    .then((response) => {
      this.users = response.data;
    })
    }, 10000)
    ,
  this.getColor();

  },
  methods: {
     getColor(id) {
      if (id+1 == 1) {
        return "gold";
      } else if (id+1 == 2) {
        return "silver"; 
      } else if (id+1 == 3) {
        return "bronze";        
      } else {
        return "white";
      }
    },
    generateCode() {
      const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
      let code = '';
      for (let i = 0; i < 6; i++) {
        const randomIndex = Math.floor(Math.random() * characters.length);
        code += characters[randomIndex];
      }
      return code;
    },
    getProcent(id) {
      if (id == 1) {
        return 15;
      } else if (id == 2) {
        return 10; 
      } else if (id == 3) {
        return 5;        
      }
    },
    

  }
}
</script>

<style lang="css" scoped>
.ps-table-rating {
  font-family: AlegreyaSans;
  width: 79vw;
  margin: 20px auto;
  background-color: var(--offers-bg);
  
}

table {
	width: 100%;
	border: none;
	margin-bottom: 20px;
}
table thead th {
	font-weight: bold;
	border: none;
	padding: 10px 15px;
	background: #000000b0;
  color: white;
	font-size: 28px;
	border-right: 1px solid #ddd;
}
table tbody td {
	text-align: left;
	border-right: 1px solid #ddd;
	padding: 10px 15px;
	font-size: 28px;
}
table thead tr th:first-child, table tbody tr td:first-child {
	border-left: none;
}
table thead tr th:last-child, table tbody tr td:last-child {
	border-right: none;
}
table tbody tr:nth-child(even){
	background: #f3f3f37d;
}

th {
  padding: 10px;
  border-bottom: 1px solid black;
  color: black;
}

h1 {
  padding-top: 30px;
  text-align: center;
  color: var(--main-font-color);
  font-family: MidpointPro;
}

table {
  width: 79vw;
  border-collapse: collapse; 
  padding: 20px;
  color: rgb(0, 0, 0);
  font-weight: bold;
}

.idTable {
  text-align: center;
}

.rowTable {
  height: 60px;
  position: relative;
}

.rowTable:last-child {
  border-bottom: none;
}

.bodyTable:last-child {
  border-bottom: none;
}

.nameTable {
  position: relative;
  display: flex;
  height: 60px;
  width: 100%;
  align-items: center;
  justify-content: space-between;
  padding: 10px;
  box-sizing: border-box;
  font-size: 30px;
}


.ageTable {
  text-align: center;
  width: 100%;
  font-family: MidpointPro;
}

.gold {
  background-image: url('../assets/images/1.png');
  background-repeat: no-repeat;
  background-position: center;
  background-size: calc(100%/7);
  color: transparent;
}

.silver {
  background-image: url('../assets/images/2.png');
  background-repeat: no-repeat;
  background-position: center;
  background-size: calc(100%/7);
  color: transparent;
}

.bronze {
  background-image: url('../assets/images/3.png');
  background-repeat: no-repeat;
  background-position: center;
  background-size: calc(100%/7);
  color: transparent;
}
</style>
