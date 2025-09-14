import { useUserStore } from "~/stores/user";

export default defineNuxtRouteMiddleware((to, from) => {
  const userStore = useUserStore();

  if (!userStore.token && (to.path === "/todo" || to.path === "/settings")) {
    return navigateTo("/signin");
  }
});
