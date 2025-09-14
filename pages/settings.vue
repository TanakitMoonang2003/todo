<template>
  <div class="max-w-md mx-auto p-6 bg-white rounded shadow space-y-4">
    <h2 class="text-2xl text-purple-700">👤 Profile</h2>

    <!-- Avatar -->
    <div class="flex items-center gap-4">
      <img
        v-if="avatarPreview || userStore.user?.avatar"
        :src="avatarPreview || userStore.user.avatar"
        class="w-20 h-20 rounded-full border"
      />
      <input type="file" @change="onFileChange" />
    </div>

    <!-- ข้อมูล -->
    <form @submit.prevent="updateProfile" class="space-y-3">
      <input
        v-model="username"
        placeholder="Username"
        class="w-full border p-2 rounded"
      />
      <input
        v-model="email"
        type="email"
        placeholder="Email"
        class="w-full border p-2 rounded"
      />
      <input
        v-model="password"
        type="password"
        placeholder="New Password (optional)"
        class="w-full border p-2 rounded"
      />
      <button
        class="w-full bg-purple-600 text-white py-2 rounded hover:bg-purple-700"
      >
        Save
      </button>
    </form>
  </div>
</template>

<script setup>
import { ref, onMounted } from "vue";
import { useUserStore } from "~/stores/user";

const userStore = useUserStore();
const username = ref("");
const email = ref("");
const password = ref("");
const avatarFile = ref(null);
const avatarPreview = ref("");

onMounted(() => {
  if (userStore.user) {
    username.value = userStore.user.username;
    email.value = userStore.user.email;
  }
});

function onFileChange(e) {
  avatarFile.value = e.target.files[0];
  avatarPreview.value = URL.createObjectURL(avatarFile.value);
}

async function updateProfile() {
  // อัปเดตข้อมูล profile
  const updated = await $fetch("/api/auth/update", {
    method: "PUT",
    body: {
      username: username.value,
      email: email.value,
      password: password.value || undefined,
    },
    headers: { Authorization: `Bearer ${userStore.token}` },
  });

  // อัปโหลด avatar ถ้ามี
  if (avatarFile.value) {
    const formData = new FormData();
    formData.append("avatar", avatarFile.value);

    const res = await $fetch("/api/auth/upload-avatar", {
      method: "POST",
      body: formData,
      headers: { Authorization: `Bearer ${userStore.token}` },
    });

    // ✅ update avatar ใน store
    userStore.setUser({
      ...userStore.user,
      avatar: res.avatar,
    });
  } else {
    // ✅ update user ธรรมดา
    userStore.setUser(updated.user);
  }

  alert("✅ Profile updated!");
}
</script>
