import { connectDB } from "../../utils/db";
import Task from "../../models/Task";
import { getUserFromToken } from "../../utils/auth";

export default defineEventHandler(async (event) => {
  await connectDB();
  const user = await getUserFromToken(event);
  if (!user)
    throw createError({ statusCode: 401, statusMessage: "Unauthorized" });

  const body = await readBody(event);
  return await Task.create({ title: body.title, owner: user._id });
});
