<template>
  <div class="p-6 max-w-2xl mx-auto">
    <div class="flex justify-between items-center mb-6">
      <h2 class="text-2xl text-purple-700 font-bold">📝 My Tasks</h2>
      <button
        @click="showAddModal = true"
        class="bg-purple-600 text-white px-4 py-2 rounded-full hover:bg-purple-700 flex items-center gap-2"
      >
        ➕ Add Task
      </button>
    </div>

    <!-- แสดงรายการ Task -->
    <div class="space-y-3">
      <div
        v-for="task in tasks"
        :key="task._id"
        :class="getCategoryColorClass(task.category)"
        class="p-4 rounded-2xl shadow-sm"
      >
        <div class="flex justify-between items-start">
          <div class="flex-1">
            <div class="flex items-center gap-2 mb-2">
              <div
                :class="getCategoryDotClass(task.category)"
                class="w-3 h-3 rounded-full"
              ></div>
              <span class="text-sm font-medium text-gray-600">{{
                task.category || "General"
              }}</span>
            </div>

            <h3
              :class="{ 'line-through opacity-60': task.completed }"
              class="text-lg font-semibold text-gray-800 mb-1"
            >
              {{ task.title }}
            </h3>

            <p
              v-if="task.reminder"
              class="text-sm text-gray-600 flex items-center gap-1"
            >
              ⏰ {{ formatDateTime(task.reminder) }}
            </p>
          </div>

          <div class="flex items-center gap-2">
            <button
              @click="toggleTask(task)"
              :class="
                task.completed
                  ? 'bg-gray-500 hover:bg-gray-600'
                  : 'bg-green-500 hover:bg-green-600'
              "
              class="w-8 h-8 rounded-full text-white flex items-center justify-center"
            >
              {{ task.completed ? "↶" : "✓" }}
            </button>
            <button
              @click="editTask(task)"
              class="w-8 h-8 rounded-full bg-yellow-500 hover:bg-yellow-600 text-white flex items-center justify-center"
            >
              ✏️
            </button>
            <button
              @click="deleteTask(task._id)"
              class="w-8 h-8 rounded-full bg-red-500 hover:bg-red-600 text-white flex items-center justify-center"
            >
              🗑
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal Add Task -->
    <div
      v-if="showAddModal"
      class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50"
    >
      <div class="bg-white p-6 rounded-2xl shadow-xl w-96 mx-4">
        <h3 class="text-xl font-bold mb-4 text-gray-800">➕ Add New Task</h3>
        <input
          v-model="newTask"
          placeholder="Task title"
          class="w-full border border-gray-300 rounded-xl p-3 mb-3 focus:outline-none focus:ring-2 focus:ring-purple-500"
        />
        <select
          v-model="newCategory"
          class="w-full border border-gray-300 rounded-xl p-3 mb-3 focus:outline-none focus:ring-2 focus:ring-purple-500"
        >
          <option disabled value="">-- Select Category --</option>
          <option>Work</option>
          <option>Study</option>
          <option>Personal</option>
        </select>
        <input
          v-model="newReminder"
          type="datetime-local"
          class="w-full border border-gray-300 rounded-xl p-3 mb-4 focus:outline-none focus:ring-2 focus:ring-purple-500"
        />
        <div class="flex justify-end gap-3">
          <button
            @click="closeAddModal"
            class="px-4 py-2 rounded-xl bg-gray-200 text-gray-700 hover:bg-gray-300"
          >
            Cancel
          </button>
          <button
            @click="saveTask"
            class="px-4 py-2 rounded-xl bg-purple-600 text-white hover:bg-purple-700"
          >
            Save
          </button>
        </div>
      </div>
    </div>

    <!-- Modal Edit Task -->
    <div
      v-if="editingTask"
      class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50"
    >
      <div class="bg-white p-6 rounded-2xl shadow-xl w-96 mx-4">
        <h3 class="text-xl font-bold mb-4 text-gray-800">✏️ Edit Task</h3>
        <input
          v-model="editTitle"
          class="w-full border border-gray-300 rounded-xl p-3 mb-3 focus:outline-none focus:ring-2 focus:ring-purple-500"
          placeholder="Task title"
        />
        <select
          v-model="editCategory"
          class="w-full border border-gray-300 rounded-xl p-3 mb-3 focus:outline-none focus:ring-2 focus:ring-purple-500"
        >
          <option>Work</option>
          <option>Study</option>
          <option>Personal</option>
        </select>
        <input
          v-model="editReminder"
          type="datetime-local"
          class="w-full border border-gray-300 rounded-xl p-3 mb-4 focus:outline-none focus:ring-2 focus:ring-purple-500"
        />
        <div class="flex justify-end gap-3">
          <button
            @click="cancelEdit"
            class="px-4 py-2 rounded-xl bg-gray-200 text-gray-700 hover:bg-gray-300"
          >
            Cancel
          </button>
          <button
            @click="updateTask"
            class="px-4 py-2 rounded-xl bg-purple-600 text-white hover:bg-purple-700"
          >
            Save
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from "vue";
import { useUserStore } from "~/stores/user";

const tasks = ref([]);
const newTask = ref("");
const newCategory = ref("");
const newReminder = ref("");
const showAddModal = ref(false);

const editingTask = ref(null);
const editTitle = ref("");
const editCategory = ref("");
const editReminder = ref("");

const userStore = useUserStore();

// ฟังก์ชันสำหรับกำหนดสีตามหมวดหมู่
function getCategoryColorClass(category) {
  const colorMap = {
    Work: "bg-blue-100 border-l-4 border-blue-400",
    Study: "bg-purple-100 border-l-4 border-purple-400",
    Personal: "bg-pink-100 border-l-4 border-pink-400",
  };
  return colorMap[category] || "bg-orange-100 border-l-4 border-orange-400";
}

function getCategoryDotClass(category) {
  const colorMap = {
    Work: "bg-blue-400",
    Study: "bg-purple-400",
    Personal: "bg-pink-400",
  };
  return colorMap[category] || "bg-orange-400";
}

// ฟังก์ชันสำหรับจัดรูปแบบวันที่
function formatDateTime(dateString) {
  if (!dateString) return "";
  return new Date(dateString).toLocaleString("th-TH", {
    year: "numeric",
    month: "short",
    day: "numeric",
    hour: "2-digit",
    minute: "2-digit",
  });
}

// โหลด Tasks
async function fetchTasks() {
  tasks.value = await $fetch("/api/tasks", {
    headers: { Authorization: `Bearer ${userStore.token}` },
  });
}

// เปิด popup
function closeAddModal() {
  showAddModal.value = false;
  newTask.value = "";
  newCategory.value = "";
  newReminder.value = "";
}

// บันทึก Task
async function saveTask() {
  if (!newTask.value || !newCategory.value) {
    alert("กรุณากรอกชื่อ task และเลือกหมวดหมู่");
    return;
  }

  try {
    const newTaskData = await $fetch("/api/tasks", {
      method: "POST",
      body: {
        title: newTask.value,
        category: newCategory.value,
        reminder: newReminder.value,
        createdAt: new Date().toISOString(),
        updatedAt: new Date().toISOString(),
      },
      headers: { Authorization: `Bearer ${userStore.token}` },
    });

    // เพิ่ม task ใหม่เข้า array
    tasks.value.push(newTaskData);
    closeAddModal();
  } catch (error) {
    console.error("Error saving task:", error);
    alert("เกิดข้อผิดพลาดในการบันทึก task");
  }
}

// toggle completed
async function toggleTask(task) {
  const updateData = {
    completed: !task.completed,
    completedAt: !task.completed ? new Date().toISOString() : null,
  };

  await $fetch(`/api/tasks/${task._id}`, {
    method: "PUT",
    body: updateData,
    headers: { Authorization: `Bearer ${userStore.token}` },
  });
  fetchTasks();
}

// ลบ Task
async function deleteTask(id) {
  await $fetch(`/api/tasks/${id}`, {
    method: "DELETE",
    headers: { Authorization: `Bearer ${userStore.token}` },
  });
  fetchTasks();
}

// เริ่มแก้ไข
function editTask(task) {
  editingTask.value = task;
  editTitle.value = task.title;
  editCategory.value = task.category;
  editReminder.value = task.reminder ? task.reminder.slice(0, 16) : "";
}

// ยกเลิกแก้ไข
function cancelEdit() {
  editingTask.value = null;
}

// บันทึกการแก้ไข
async function updateTask() {
  await $fetch(`/api/tasks/${editingTask.value._id}`, {
    method: "PUT",
    body: {
      title: editTitle.value,
      category: editCategory.value,
      reminder: editReminder.value,
    },
    headers: { Authorization: `Bearer ${userStore.token}` },
  });
  editingTask.value = null;
  fetchTasks();
}

onMounted(fetchTasks);
</script>
