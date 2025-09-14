import { connectDB } from "../../utils/db";
import User from "../../models/User";
import { getUserFromToken } from "../../utils/auth";
import bcrypt from "bcrypt";

export default defineEventHandler(async (event) => {
  await connectDB();

  const user = await getUserFromToken(event);
  if (!user) {
    throw createError({ statusCode: 401, statusMessage: "Unauthorized" });
  }

  const body = await readBody(event);

  if (body.username) user.username = body.username;
  if (body.email) user.email = body.email;
  if (body.password) {
    const hashed = await bcrypt.hash(body.password, 10);
    user.password = hashed;
  }

  await user.save();

  return {
    message: "Profile updated successfully",
    user: {
      username: user.username,
      email: user.email,
      avatar: user.avatar,
    },
  };
});
