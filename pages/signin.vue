<template>
  <div
    class="min-h-screen bg-gradient-to-b from-purple-600 to-purple-400 flex items-center justify-center p-4"
  >
    <div class="w-full max-w-sm">
      <!-- Header with Logo -->
      <div class="bg-purple-600 rounded-t-3xl p-8 text-center">
        <div
          class="w-16 h-16 bg-white rounded-full mx-auto mb-4 flex items-center justify-center"
        >
          <div
            class="w-12 h-12 bg-purple-600 rounded-full flex items-center justify-center"
          >
            <span class="text-white text-xl">🐻</span>
          </div>
        </div>
      </div>

      <!-- Main Form -->
      <div class="bg-white rounded-b-3xl p-6">
        <h1 class="text-2xl font-bold text-center text-gray-800 mb-8">
          Welcome
        </h1>

        <div class="space-y-4">
          <!-- Email Field -->
          <div class="relative">
            <input
              v-model="email"
              type="email"
              placeholder="Username"
              class="w-full p-4 bg-gray-50 rounded-2xl border-none focus:outline-none focus:ring-2 focus:ring-purple-500 text-gray-700"
            />
            <div class="absolute right-4 top-1/2 transform -translate-y-1/2">
              <div
                class="w-6 h-6 bg-gray-300 rounded-full flex items-center justify-center"
              >
                <span class="text-gray-600 text-xs">✓</span>
              </div>
            </div>
          </div>

          <!-- Password Field -->
          <div class="relative">
            <input
              v-model="password"
              :type="showPassword ? 'text' : 'password'"
              placeholder="Password"
              class="w-full p-4 bg-gray-50 rounded-2xl border-none focus:outline-none focus:ring-2 focus:ring-purple-500 text-gray-700 pr-12"
            />
            <button
              type="button"
              @click="showPassword = !showPassword"
              class="absolute right-4 top-1/2 transform -translate-y-1/2 text-gray-400 hover:text-gray-600"
            >
              <svg
                v-if="showPassword"
                class="w-5 h-5"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.878 9.878L8.464 8.464M9.878 9.878l-6.415-6.415m6.415 6.415L8.464 8.464m5.656 5.656L15.536 15.536m-1.414-1.414L8.464 8.464M15.536 15.536l6.415 6.415"
                />
              </svg>
              <svg
                v-else
                class="w-5 h-5"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"
                />
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"
                />
              </svg>
            </button>
          </div>

          <!-- Forgot Password -->
          <div class="text-right">
            <button
              type="button"
              class="text-sm text-gray-500 hover:text-purple-600 transition-colors"
              @click="forgotPassword"
            >
              Forgot your password?
            </button>
          </div>

          <!-- Login Button -->
          <button
            @click="login"
            class="w-full bg-purple-600 text-white py-4 rounded-2xl font-medium hover:bg-purple-700 transition-colors mt-6"
          >
            Login
          </button>
        </div>

        <!-- Sign In Button -->
        <button
          @click="signup"
          class="w-full border-2 border-purple-600 text-purple-600 py-4 rounded-2xl font-medium mt-4 hover:bg-purple-50 transition-colors"
        >
          Sign up
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from "vue";
import { useUserStore } from "../stores/user";

const email = ref("");
const password = ref("");
const showPassword = ref(false);
const userStore = useUserStore();

const login = async () => {
  try {
    const res = await $fetch("/api/auth/signin", {
      method: "POST",
      body: { username: email.value, password: password.value },
    });

    userStore.setUser({ username: res.username });
    userStore.setToken(res.token);

    // Redirect ไปหน้า Home
    await navigateTo("/");
  } catch (err) {
    alert("❌ Login failed: " + err.data?.statusMessage);
  }
};

const signup = () => {
  navigateTo("/signup");
};

const forgotPassword = () => {
  console.log("Forgot password clicked");
};
</script>

<style scoped>
.bg-gradient-to-b {
  background: linear-gradient(to bottom, #9333ea, #a855f7);
}
</style>
