import { createStore } from 'vuex'
import createPersistedState from 'vuex-persistedstate';

export default createStore({
    state: {
        user: null,
        cartIsEmpty: null,
        isLoaded: false,
        isRegistred: false,
    },
    getters: {
        user: (state) => {
            return state.user;
        },
        cartIsEmpty: (state) => {
            return state.cartIsEmpty;
        },
        isLoaded: (state) => {
            return state.isLoaded;
        },
        isRegistred: (state) => {
            return state.isRegistred
        },

    },
    mutations: {
        user(state, user) {
            state.user = user;
        },
        cartIsEmpty(state, cartIsEmpty) {
            state.cartIsEmpty = cartIsEmpty;
        },
        isLoaded(state, isLoaded) {
            state.isLoaded = isLoaded;
        },
        isRegistred(state, isRegistred) {
            state.isRegistred = isRegistred;
        }

    },
    actions: {
        user(context, user) {
            context.commit('user', user);
        },
        cartIsEmpty(context, cartIsEmpty) {
            context.commit('cartIsEmpty', cartIsEmpty);
        },
        isLoaded(context, isLoaded) {
            context.commit('isLoaded', isLoaded);
        },
        isRegistred(context, isRegistred) {
            context.commit('isRegistred', isRegistred);
        }

    },
    modules: {},
    plugins: [createPersistedState()]
})