// routes/branch.routes.js
import express from "express";
import { uploadImage } from "../middleware/upload.middleware.js"; // named import
import {
  createBranch,
  updateBranch,
  getAllBranches,
  getBranchById,
  deleteBranch
} from "../controllers/branch.controller.js";

const router = express.Router();

// Create branch with optional image upload
router.post("/", uploadImage("branches").single("branch_image"), createBranch); // Correct

// Get all branches
router.get("/", getAllBranches); // Correct

// Get branch by ID
router.get("/:id", getBranchById); // Correct

// Update branch (optional image upload)
router.put("/:id", uploadImage("branches").single("branch_image"), updateBranch); // Correct

// Delete branch
router.delete("/:id", deleteBranch); // Correct

export default router;