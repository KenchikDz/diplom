import { createRouter, createWebHistory } from 'vue-router';
import Home from '../pages/ps-home.vue';
import Catalog from '../pages/ps-catalog.vue';
import PsCatalogItemPage from '../pages/ps-catalog-item-page.vue';
import PsAuth from '../pages/ps-auth.vue';
import PsRegister from '../pages/ps-registration.vue';
import PsProfile from '../pages/ps-profile.vue';
import PsConfirm from '../components/ps-confirm.vue';
import PsSushiDriver from '../pages/ps-sushi-driver.vue';
const routes = [{
        path: '/',
        component: Home
    },
    {
        path: '/catalog',
        component: Catalog
    },
    {
        path: '/catalog/:id',
        component: PsCatalogItemPage,
    },
    {
        path: '/Auth',
        component: PsAuth,
    },
    {
        path: '/Register',
        component: PsRegister,
    },
    {
        path: '/Profile',
        component: PsProfile
    },
    {
        path: '/Confirm',
        component: PsConfirm
    },
    {
        path: '/Game',
        component: PsSushiDriver
    }
]

const router = createRouter({
    history: createWebHistory(),
    routes
})

export default router;