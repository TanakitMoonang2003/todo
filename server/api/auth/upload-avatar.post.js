import { connectDB } from "../../utils/db";
import User from "../../models/User";
import { getUserFromToken } from "../../utils/auth";
import formidable from "formidable";
import { fileURLToPath } from "url";
import { dirname, join } from "path";

// ปิด body parser ของ Nuxt default เพื่อใช้ formidable
export const config = {
  api: {
    bodyParser: false,
  },
};

export default defineEventHandler(async (event) => {
  await connectDB();
  const user = await getUserFromToken(event);
  if (!user) {
    throw createError({ statusCode: 401, statusMessage: "Unauthorized" });
  }

  // ตั้ง path absolute
  const __dirname = dirname(fileURLToPath(import.meta.url));
  const uploadDir = join(__dirname, "../../public/uploads");

  const form = formidable({
    multiples: false,
    uploadDir,
    keepExtensions: true,
  });

  const [fields, files] = await new Promise((resolve, reject) => {
    form.parse(event.node.req, (err, fields, files) => {
      if (err) reject(err);
      resolve([fields, files]);
    });
  });

  const file = Array.isArray(files.avatar) ? files.avatar[0] : files.avatar;
  if (!file) {
    throw createError({ statusCode: 400, statusMessage: "No file uploaded" });
  }

  // URL สำหรับเข้าถึงไฟล์
  const filename = file.newFilename;
  const filePath = `/uploads/${filename}`;

  // update user
  user.avatar = filePath;
  await user.save();

  return { message: "Avatar uploaded", avatar: filePath };
});
