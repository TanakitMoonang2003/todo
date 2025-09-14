import { connectDB } from "../../utils/db";
import Task from "../../models/Task";
import { getUserFromToken } from "../../utils/auth";

export default defineEventHandler(async (event) => {
  await connectDB();
  const user = await getUserFromToken(event);
  if (!user)
    throw createError({ statusCode: 401, statusMessage: "Unauthorized" });

  return await Task.find({ owner: user._id });
});
