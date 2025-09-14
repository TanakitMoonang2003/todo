<template>
  <div class="min-h-screen bg-gradient-to-b from-purple-400 to-purple-600">
    <!-- Header Section -->
    <div class="px-6 pt-12 pb-8">
      <!-- Profile -->
      <div class="flex items-center gap-4 mb-8">
        <div class="w-12 h-12 bg-gray-300 rounded-full overflow-hidden">
          <img
            :src="
              user?.avatar ||
              'https://via.placeholder.com/48x48/cccccc/666666?text=👤'
            "
            alt="Profile"
            class="w-full h-full object-cover"
          />
        </div>

        <div>
          <p class="text-white text-sm opacity-90">Hello,</p>
          <h1 class="text-white text-xl font-bold">
            {{ user?.username || "User" }}
          </h1>
        </div>
      </div>

      <!-- Status Buttons -->
      <div class="flex gap-3 mb-8">
        <button
          class="px-4 py-2 bg-white bg-opacity-20 rounded-full text-white text-sm flex items-center gap-2"
        >
          <div class="w-2 h-2 bg-orange-400 rounded-full"></div>
          Project
        </button>
        <button
          class="px-4 py-2 bg-white bg-opacity-20 rounded-full text-white text-sm flex items-center gap-2"
        >
          <div class="w-2 h-2 bg-blue-400 rounded-full"></div>
          Working
        </button>
        <button
          class="px-4 py-2 bg-white bg-opacity-20 rounded-full text-white text-sm flex items-center gap-2"
        >
          <div class="w-2 h-2 bg-green-400 rounded-full"></div>
          Home
        </button>
      </div>

      <!-- Reminders Section -->
      <div class="bg-white bg-opacity-15 rounded-2xl p-4 mb-6 backdrop-blur-sm">
        <div class="flex items-center justify-between mb-3">
          <h3 class="text-white font-medium">Reminders to PrePare</h3>
          <div class="text-6xl">🐻</div>
        </div>
        <div class="bg-white bg-opacity-20 rounded-lg p-3">
          <div class="w-3 h-3 bg-blue-400 rounded-full"></div>
        </div>
      </div>
    </div>

    <!-- Content Section -->
    <div class="bg-white rounded-t-3xl flex-1 px-6 pt-6 pb-20">
      <!-- Date -->
      <h2 class="text-lg font-semibold text-gray-800 mb-6">Wed, Jun 11</h2>

      <!-- Task List -->
      <div class="space-y-4">
        <!-- Website Project Task -->
        <div class="flex items-center gap-4 p-4 bg-gray-50 rounded-xl">
          <div
            class="w-12 h-12 bg-blue-100 rounded-xl flex items-center justify-center"
          >
            <svg
              class="w-6 h-6 text-blue-500"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"
              ></path>
            </svg>
          </div>
          <div class="flex-1">
            <p class="text-blue-500 text-sm font-medium">Website Project</p>
            <p class="text-gray-800 font-medium">Bangdeng Web Project</p>
          </div>
          <p class="text-gray-400 text-sm">1 hours left</p>
        </div>

        <!-- Chaing Mai Task -->
        <div class="flex items-center gap-4 p-4 bg-gray-50 rounded-xl">
          <div
            class="w-12 h-12 bg-pink-100 rounded-xl flex items-center justify-center"
          >
            <svg
              class="w-6 h-6 text-pink-500"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"
              ></path>
            </svg>
          </div>
          <div class="flex-1">
            <p class="text-pink-500 text-sm font-medium">
              Clothing information
            </p>
            <p class="text-gray-800 font-medium">Go to Chaing Mai Towmorrow</p>
          </div>
          <p class="text-gray-400 text-sm">3 hours left</p>
        </div>
      </div>
    </div>

    <!-- Bottom Navigation -->
    <div
      class="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200"
    >
      <div class="flex justify-around items-center py-3 px-6">
        <button class="p-3 text-purple-500">
          <svg
            class="w-6 h-6"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M4 6h16M4 10h16M4 14h16M4 18h16"
            ></path>
          </svg>
        </button>
        <button class="p-3 text-gray-400">
          <svg
            class="w-6 h-6"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"
            ></path>
          </svg>
        </button>
        <button class="p-3 text-gray-400">
          <svg
            class="w-6 h-6"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"
            ></path>
          </svg>
        </button>
        <button class="p-3 text-gray-400">
          <svg
            class="w-6 h-6"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"
            ></path>
          </svg>
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useUserStore } from "../stores/user";
import { storeToRefs } from "pinia";

const userStore = useUserStore();
const { user } = storeToRefs(userStore);
</script>
