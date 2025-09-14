import { connectDB } from "../../utils/db";
import User from "../../models/User";
import bcrypt from "bcrypt";
import jwt from "jsonwebtoken";

export default defineEventHandler(async (event) => {
  await connectDB();
  const { username, password } = await readBody(event);

  const user = await User.findOne({ username });
  if (!user)
    throw createError({ statusCode: 401, statusMessage: "User not found" });

  const valid = await bcrypt.compare(password, user.password);
  if (!valid)
    throw createError({ statusCode: 401, statusMessage: "Invalid password" });

  const token = jwt.sign({ id: user._id }, process.env.JWT_SECRET, {
    expiresIn: "1d",
  });

  return { token, username: user.username };
});
