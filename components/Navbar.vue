<template>
  <!-- Top Header -->
  <div
    class="bg-gradient-to-r from-purple-600 via-purple-700 to-indigo-600 text-white p-4 shadow-lg"
  >
    <div class="flex justify-between items-center max-w-4xl mx-auto">
      <div class="flex items-center space-x-3">
        <span class="text-3xl animate-bounce">🐻</span>
        <h1 class="font-bold text-xl tracking-wide">TodoApp</h1>
      </div>
      <div class="flex items-center space-x-4" v-if="user">
        <div class="text-sm opacity-90 hidden sm:block">
          Welcome back, {{ user?.username || "User" }}! 👋
        </div>
        <button
          @click="logout"
          class="bg-red-500 hover:bg-red-600 px-4 py-2 rounded-full text-sm font-medium shadow-lg hover:shadow-xl transform hover:-translate-y-0.5 transition-all duration-200"
        >
          Logout
        </button>
      </div>
    </div>
  </div>

  <!-- Bottom Navigation -->
  <nav
    class="fixed bottom-0 left-0 right-0 bg-white/95 backdrop-blur-md border-t border-gray-200 shadow-2xl z-50 safe-area-inset-bottom"
  >
    <div class="max-w-4xl mx-auto px-2 sm:px-4">
      <div class="flex justify-around py-2 sm:py-3">
        <template v-if="user">
          <!-- Home -->
          <NuxtLink
            to="/"
            class="nav-item group"
            :class="$route.path === '/' ? 'nav-active' : ''"
          >
            <div
              class="nav-icon group-hover:-translate-y-1 transition-transform duration-200"
            >
              <svg
                class="w-5 h-5 sm:w-6 sm:h-6"
                fill="currentColor"
                viewBox="0 0 20 20"
              >
                <path
                  d="M10.707 2.293a1 1 0 00-1.414 0l-7 7a1 1 0 001.414 1.414L4 10.414V17a1 1 0 001 1h2a1 1 0 001-1v-2a1 1 0 011-1h2a1 1 0 011 1v2a1 1 0 001 1h2a1 1 0 001-1v-6.586l.293.293a1 1 0 001.414-1.414l-7-7z"
                />
              </svg>
            </div>
            <span class="nav-text">Home</span>
            <div class="nav-indicator"></div>
          </NuxtLink>

          <!-- Todo List -->
          <NuxtLink
            to="/todo"
            class="nav-item group"
            :class="$route.path === '/todo' ? 'nav-active' : ''"
          >
            <div
              class="nav-icon group-hover:-translate-y-1 transition-transform duration-200"
            >
              <svg
                class="w-5 h-5 sm:w-6 sm:h-6"
                fill="currentColor"
                viewBox="0 0 20 20"
              >
                <path
                  fill-rule="evenodd"
                  d="M3 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1zm0 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1zm0 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1z"
                  clip-rule="evenodd"
                />
              </svg>
            </div>
            <span class="nav-text">Tasks</span>
            <div class="nav-indicator"></div>
          </NuxtLink>

          <!-- Settings -->
          <NuxtLink
            to="/settings"
            class="nav-item group"
            :class="$route.path === '/settings' ? 'nav-active' : ''"
          >
            <div
              class="nav-icon group-hover:-translate-y-1 transition-transform duration-200"
            >
              <svg
                class="w-5 h-5 sm:w-6 sm:h-6"
                fill="currentColor"
                viewBox="0 0 20 20"
              >
                <path
                  fill-rule="evenodd"
                  d="M11.49 3.17c-.38-1.56-2.6-1.56-2.98 0a1.532 1.532 0 01-2.286.948c-1.372-.836-2.942.734-2.106 2.106.54.886.061 2.042-.947 2.287-1.561.379-1.561 2.6 0 2.978a1.532 1.532 0 01.947 2.287c-.836 1.372.734 2.942 2.106 2.106a1.532 1.532 0 012.287.947c.379 1.561 2.6 1.561 2.978 0a1.533 1.533 0 012.287-.947c1.372.836 2.942-.734 2.106-2.106a1.533 1.533 0 01.947-2.287c1.561-.379 1.561-2.6 0-2.978a1.532 1.532 0 01-.947-2.287c.836-1.372-.734-2.942-2.106-2.106a1.532 1.532 0 01-2.287-.947zM10 13a3 3 0 100-6 3 3 0 000 6z"
                  clip-rule="evenodd"
                />
              </svg>
            </div>
            <span class="nav-text">Settings</span>
            <div class="nav-indicator"></div>
          </NuxtLink>
        </template>

        <template v-else>
          <!-- Login -->
          <NuxtLink
            to="/signin"
            class="nav-item group"
            :class="$route.path === '/signin' ? 'nav-active' : ''"
          >
            <div
              class="nav-icon group-hover:-translate-y-1 transition-transform duration-200"
            >
              <svg
                class="w-5 h-5 sm:w-6 sm:h-6"
                fill="currentColor"
                viewBox="0 0 20 20"
              >
                <path
                  fill-rule="evenodd"
                  d="M3 3a1 1 0 011 1v12a1 1 0 11-2 0V4a1 1 0 011-1zm7.707 3.293a1 1 0 010 1.414L9.414 9H17a1 1 0 110 2H9.414l1.293 1.293a1 1 0 01-1.414 1.414l-3-3a1 1 0 010-1.414l3-3a1 1 0 011.414 0z"
                  clip-rule="evenodd"
                />
              </svg>
            </div>
            <span class="nav-text">Login</span>
            <div class="nav-indicator"></div>
          </NuxtLink>
        </template>
      </div>
    </div>
  </nav>
</template>

<script setup>
import { useUserStore } from "../stores/user";
import { storeToRefs } from "pinia";

const userStore = useUserStore();
const { user } = storeToRefs(userStore);

function logout() {
  userStore.logout();
  navigateTo("/signin");
}
</script>

<style scoped>
.nav-item {
  @apply relative flex flex-col items-center justify-center p-2 sm:p-3 text-gray-500 hover:text-purple-600 transition-all duration-300 rounded-xl sm:rounded-2xl hover:bg-purple-50 min-w-0 flex-1 cursor-pointer;
  min-height: 60px; /* Ensure minimum touch target size */
  touch-action: manipulation; /* Optimize for touch */
}

.nav-icon {
  @apply mb-1;
}

.nav-text {
  @apply text-xs font-medium whitespace-nowrap;
  font-size: 10px; /* Smaller text on very small screens */
}

/* Responsive text sizing */
@media (min-width: 375px) {
  .nav-text {
    font-size: 11px;
  }
}

@media (min-width: 640px) {
  .nav-text {
    @apply text-xs;
  }
}

.nav-indicator {
  @apply absolute -top-1 left-1/2 transform -translate-x-1/2 w-6 sm:w-8 h-1 bg-purple-600 rounded-full opacity-0 transition-all duration-300;
}

.nav-active {
  @apply text-purple-600 bg-purple-100;
}

.nav-active .nav-indicator {
  @apply opacity-100;
}

/* Hover effect for icons - only on non-touch devices */
@media (hover: hover) {
  .nav-item:hover .nav-icon {
    @apply text-purple-600;
  }
}

/* Active state styling */
.nav-active .nav-icon {
  @apply text-purple-600;
}

.nav-active .nav-text {
  @apply text-purple-600 font-semibold;
}

/* Subtle pulse animation for active state */
.nav-active .nav-indicator {
  animation: pulse-indicator 2s infinite;
}

@keyframes pulse-indicator {
  0%,
  100% {
    opacity: 1;
  }
  50% {
    opacity: 0.6;
  }
}

/* Ensure navigation is always visible */
nav {
  min-height: 64px;
}

@media (max-width: 639px) {
  nav {
    min-height: 60px;
  }
}

/* Safe area support for devices with notches */
.safe-area-inset-bottom {
  padding-bottom: env(safe-area-inset-bottom);
}

/* Prevent content from hiding behind nav */
body {
  padding-bottom: 64px;
}

@media (max-width: 639px) {
  body {
    padding-bottom: 60px;
  }
}
</style>
