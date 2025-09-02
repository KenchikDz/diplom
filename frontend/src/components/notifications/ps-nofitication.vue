<template>
  <transition-group name="fade" tag="div" class="ps-notifications" appear  v-if="messages.length">
      <div class="content-notif" v-for="message in messages" :key="message.id">
        <div class="content-text">
          <span>{{ message.name }}</span>
          <img src="../../assets/images/ok.png" alt="okImage" >
        </div>
      </div>
    </transition-group>
</template>

<script>
export default {
  name: 'ps-notifications',
  components: {},
  props: {
    messages: {
      type: Array,
      default: () => []
    }
  },
  data() {
    return {}
  },
  methods: {
    hideNotif() {
      let vm = this;
  if(vm.messages.length) {
    //удаление последнего уведомления
    setTimeout(() => {
      vm.messages.splice(vm.messages.length - 1, 1);
    }, 3000);
  }  
},
  },
  watch: {
    //вызов функции удаления уведомления при обновлении массива с уведомлениями
    messages() {
      this.hideNotif();
    }
  },
  updated() {
    this.hideNotif();
  },
  mounted() {
    this.hideNotif();
  },
}
</script>

<style lang="css" scoped>
.ps-notifications {
  position: fixed;
  height: auto;
  width: 20vw;
  top: 16vh;
  right: 3vw;
  z-index: 30;
  padding: 10px;
  color: var(--main-font-color);
  display: flex;
  flex-direction: column;
  font-family: AlegreyaSans;
}

.content-notif {
  display: flex;
  flex-direction: row;
  align-items: center;
  justify-content: center;
  padding: 20px;
  margin: 10px;
  background-color: var(--offers-color);
}

.content-text {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.content-text img {
  width: calc(100%/10);
}

.fade-move,
.fade-enter-active,
.fade-leave-active {
  transition: all 0.5s ease;
}

.fade-enter-from,
.fade-leave-to {
  height: 62px;
  opacity: 0;
  transform: translateX(30px);
}

.fade-leave-active {
  height: 62px;
  transform: translateX(30px);
}
</style>
