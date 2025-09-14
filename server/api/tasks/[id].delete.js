import { connectDB } from "../../utils/db";
import Task from "../../models/Task";
import { getUserFromToken } from "../../utils/auth";

export default defineEventHandler(async (event) => {
  await connectDB();
  const user = await getUserFromToken(event);
  if (!user)
    throw createError({ statusCode: 401, statusMessage: "Unauthorized" });

  const id = event.context.params.id;
  await Task.findOneAndDelete({ _id: id, owner: user._id });

  return { message: "Task deleted" };
});
