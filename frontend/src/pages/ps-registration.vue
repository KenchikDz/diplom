<template>
  <div class="ps-registration">
    <h2>РЕГИСТРАЦИЯ</h2>
    <form @submit.prevent="handleData">
      <div class="contain__data-inputs">
        <input type="text" class="email" required placeholder="Введите ваше имя" v-model="name">
        <input type="text" class="password" required placeholder="Введите вашу фамилию" v-model="secondName">
        <input 
         type="text"
         required
         v-model="numberPhone"
         v-mask="'+7 (###) ### ##-##'"
        placeholder="+7 (___) ___ __-__"
         >
        <input type="email" class="password" required placeholder="Введите вашу почту" v-model="email">
        <input type="password" class="password" required placeholder="Введите ваш пароль" v-model="password" autocomplete="on">
        <input type="password" class="password" required placeholder="Повторите ваш пароль" v-model="confirmPassword" autocomplete="on">
      </div>      
      <button type="submit">
        Зарегистрироваться
      </button>
      <p v-if="this.passConf == 'else'" style="color: var(--main-font-color);">Ваши пароли не совпадают</p>
      <p v-if="this.nameCheck == 'else'" style="color: var(--main-font-color);">Имя и фамилия не должны содержать цифры.</p>
    </form>
  </div>
</template>

<script>
import axios from 'axios';
import { directive as mask } from 'vue-the-mask';
import { mapGetters } from 'vuex';
export default {
  name: 'ps-registration',
  components: {
  },
  props: {},
  data() {
    return {
      name:'',
      secondName: '',
      numberPhone: '',
      email: '',
      password: '',
      confirmPassword: '',
      passConf: true,
      nameCheck: true
    }
  },
  directives: {
    mask
  },
  mounted() {},
  methods: {
    async handleData() {

      //проверка на наличие цифр в полях ввода
      const nameRegex = /\d/;
      if (nameRegex.test(this.name) || nameRegex.test(this.secondName)) {
        this.nameCheck = 'else';
        return;
      } else {
        this.nameCheck = 'true';
      }

      if (this.password !== this.confirmPassword) {
        // Если пароли не совпадают - выводит сообщение об этом
        this.passConf = 'else';
        console.error('Пароли не совпадают.');
        return;
      } else {
        this.passConf = 'true';
      }

      // Отправка данных по адресу на сервер
      try {
        const response = await axios.post('http://localhost:4000/register', {
          Name: this.name,
          SecondName: this.secondName,
          NumberPhone: this.numberPhone,
          Email: this.email,
          Password: this.password,
        });

        console.log(response);
        this.$store.dispatch('isRegistred', true);
        this.$router.push('/Auth');
      } catch (error) {
        // Handle registration error
        console.error('Registration failed', error);
      }
    }
  },
computed: {
  ...mapGetters(['user', 'isRegistred'])
}
}
</script>

<style lang="css" scoped>

.ps-registration {
  height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  font-family: MidpointPro;
}

.ps-registration form {
  display: flex;
  flex-direction: column;
  height: 400px;
  width: 300px;
  background-color: var(--head-color);
  margin: 0x auto;
  padding: 10px;
  box-shadow: 10px 10px 10px var(--head-color);
  justify-content: space-between;
  text-align: center;
}

.contain__data-inputs {
  display: flex;
  flex-direction: column;
}

form input, button {
  height: 30px;
  margin: 10px auto;
  width: 90%;
  outline: none;
  border: none;
  padding: 5px;
  font-family: AlegreyaSans;
}

input:focus {
  border: none;
}

button {
  background-color: var(--all-buttons-color);
  color: var(--main-font-color);
  transition: all 0.3s ease-in-out;
}

button:hover {
  background-color: var(--head-color);
  color: var(--main-font-color);
  cursor: pointer;
  box-shadow: 5px 5px 8px gray;
}

h2 {
  color: var(--main-font-color);
}









</style>
