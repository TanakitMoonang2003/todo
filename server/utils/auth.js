import jwt from "jsonwebtoken";
import User from "../models/User";
import { connectDB } from "./db";

export async function getUserFromToken(event) {
  await connectDB();
  const authHeader = getHeader(event, "authorization");

  if (!authHeader) return null;

  try {
    const token = authHeader.split(" ")[1]; // "Bearer <token>"
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    return await User.findById(decoded.id);
  } catch (err) {
    return null;
  }
}
