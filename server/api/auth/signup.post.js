import { connectDB } from "../../utils/db";
import User from "../../models/User";

export default defineEventHandler(async (event) => {
  await connectDB();
  const body = await readBody(event);

  // เช็คว่า email ถูกใช้แล้วหรือยัง
  const existingUser = await User.findOne({ email: body.email });
  if (existingUser) {
    throw createError({
      statusCode: 400,
      statusMessage: "Email already exists",
    });
  }

  const user = new User(body);
  await user.save();

  return { message: "Signup successful" };
});
