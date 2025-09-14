import { defineStore } from "pinia";

export const useUserStore = defineStore("user", {
  state: () => ({
    user: process.client
      ? JSON.parse(localStorage.getItem("user") || "null")
      : null,
    token: process.client ? localStorage.getItem("token") : null,
  }),
  actions: {
    setUser(data) {
      this.user = data;
      if (process.client) {
        localStorage.setItem("user", JSON.stringify(data));
      }
    },
    setToken(token) {
      this.token = token;
      if (process.client) {
        localStorage.setItem("token", token);
      }
    },
    logout() {
      this.user = null;
      this.token = null;
      if (process.client) {
        localStorage.removeItem("user");
        localStorage.removeItem("token");
      }
    },
  },
});
