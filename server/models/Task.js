import mongoose from "mongoose";

const TaskSchema = new mongoose.Schema({
  title: String,
  completed: { type: Boolean, default: false },
  category: {
    type: String,
    enum: ["Work", "Study", "Personal"],
    default: "Personal",
  },
  reminder: { type: Date },
  owner: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },
});

export default mongoose.models.Task || mongoose.model("Task", TaskSchema);
