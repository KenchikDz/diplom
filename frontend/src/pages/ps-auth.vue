<template>
  <div class="ps-auth">
    <h2>ВХОД</h2>
    <form action="" method="post" @submit.prevent="handleSubmit">
      <h2 v-if="this.isRegistred">Вы успешно зарегистрировались!</h2>
      <div class="contain__data-inputs">
        <input type="email" class="password" required placeholder="Введите вашу почту" v-model="email">
        <input type="password" class="password" required placeholder="Введите ваш пароль" v-model="password" autocomplete="on">
      </div>      
      <input type="submit" value="Войти">
    </form>
  </div>
</template>

<script>
import axios from 'axios';
import { mapGetters } from 'vuex';

export default {
  name: 'ps-auth',
  components: {},
  props: {},
  data() {
    return {
      email: '',
      password: '',
      message: ''
    }
  },
  mounted() {
    setTimeout(() => {
      this.$store.dispatch('isRegistred', false);
    }, 5000);
  },
  methods: {

  async handleSubmit() {
  //отправка запроса на проверку верных данных
  await axios.post('http://localhost:4000/login/' + this.email + '/' + this.password,{
    Email: this.email,
    Password: this.password,
  })
  //если запрос успешен, то возвращает все данные пользователя в хранилище и отправляет на страницу профиля
    .then((response) => {
      this.$store.dispatch('user', response.data[0]);
      this.$router.push('/profile');
    })
  }
},
computed: {
  ...mapGetters(['user', 'isRegistred'])
}
}
</script>

<style lang="css" scoped>

.ps-auth {
  height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  font-family: MidpointPro;
}

.ps-auth form {
  display: flex;
  flex-direction: column;
  min-height: 200px;
  width: 300px;
  background-color: var(--head-color);
  margin: 0x auto;
  padding: 10px;
  box-shadow: 10px 10px 10px var(--head-color);
  justify-content: space-between;
  font-family: AlegreyaSans;
}

.contain__data-inputs {
  display: flex;
  flex-direction: column;
  font-family: AlegreyaSans;
}

form input {
  height: 30px;
  margin: 10px auto;
  width: 90%;
  outline: none;
  border: none;
  padding: 5px;
  font-family: AlegreyaSans;
}

form h2 {
  text-align: center;
}

input:focus {
  border: none;
}

input[type="submit"] {
  background-color: var(--all-buttons-color);
  color: var(--main-font-color);
  transition: all 0.5s ease;
}

input[type="submit"]:hover {
  background-color: var(--head-color);
  color: var(--main-font-color);
  cursor: pointer;
  box-shadow: 2px 2px 40px gray;
}

h2 {
  color: var(--main-font-color);
}

</style>