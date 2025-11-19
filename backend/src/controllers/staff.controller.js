import { PrismaClient } from "@prisma/client";
import bcrypt from "bcryptjs";

const prisma = new PrismaClient();
const SALT_ROUNDS = 10;

// =================== CREATE STAFF ===================
export const createStaff = async (req, res) => {
  try {
    const {
      first_name,
      last_name,
      middle_name,
      gender,
      dob,
      email,
      phone,
      username,
      password,
      role,
      status,
      staff_role,
      salary_type,
      fixed_salary,
      hourly_rate,
      commission_rate_percent,
      login_enabled,
      branch_id,
      exit_date,
    } = req.body;

    // Get uploaded image URL if available
    const profile_photo = req.file ? req.file.path : null;

    // Check if user already exists
    const existingUser = await prisma.user.findFirst({
      where: { OR: [{ email }, { username }, { phone }] },
    });

    if (existingUser) {
      return res.status(400).json({
        success: false,
        message: "Email, username, or phone already exists.",
      });
    }

    // Hash password
    const hashedPassword = await bcrypt.hash(password, SALT_ROUNDS);

    // Transaction: create user + staff
    const newStaff = await prisma.$transaction(async (tx) => {
      const user = await tx.user.create({
        data: {
          first_name,
          last_name,
          middle_name,
          gender,
          dob: dob ? new Date(dob) : null,
          email,
          phone,
          username,
          password: hashedPassword,
          profile_photo,
          role,
          status,
        },
      });

      const staff = await tx.staff.create({
        data: {
          staff_id: `STF-${Date.now()}`,
          staff_role,
          salary_type,
          fixed_salary,
          hourly_rate,
          commission_rate_percent,
          login_enabled: login_enabled ?? false,
          user_id: user.id,
          branch_id: branch_id ? Number(branch_id) : null,
          exit_date: exit_date ? new Date(exit_date) : null,
        },
        include: { user: true, branch: true },
      });

      return staff;
    });

    res.status(201).json({
      success: true,
      message: "Staff created successfully",
      data: newStaff,
    });
  } catch (error) {
    console.error("Create staff error:", error);
    res.status(500).json({
      success: false,
      message: "Error creating staff",
      error: error.message,
    });
  }
};

// =================== UPDATE STAFF ===================
export const updateStaff = async (req, res) => {
  try {
    const { id } = req.params; // staff ID
    const {
      first_name,
      last_name,
      middle_name,
      gender,
      dob,
      email,
      phone,
      username,
      password, // optional
      role,
      status,
      staff_role,
      salary_type,
      fixed_salary,
      hourly_rate,
      commission_rate_percent,
      login_enabled,
      branch_id,
      exit_date,
    } = req.body;

    // Find staff and linked user
    const staff = await prisma.staff.findUnique({
      where: { id: Number(id) },
      include: { user: true },
    });

    if (!staff) {
      return res.status(404).json({
        success: false,
        message: "Staff not found",
      });
    }

    // Handle uploaded image
    const profile_photo = req.file
      ? req.file.path
      : staff.user.profile_photo;

    // Hash password if provided
    const hashedPassword = password
      ? await bcrypt.hash(password, SALT_ROUNDS)
      : staff.user.password;

    // Transaction: update user + staff
    const updatedStaff = await prisma.$transaction(async (tx) => {
      // Update user
      await tx.user.update({
        where: { id: staff.user_id },
        data: {
          first_name,
          last_name,
          middle_name,
          gender,
          dob: dob ? new Date(dob) : null,
          email,
          phone,
          username,
          password: hashedPassword,
          profile_photo,
          role,
          status,
        },
      });

      // Update staff
      const updated = await tx.staff.update({
        where: { id: Number(id) },
        data: {
          staff_role,
          salary_type,
          fixed_salary,
          hourly_rate,
          commission_rate_percent,
          login_enabled,
          branch_id: branch_id ? Number(branch_id) : null,
          exit_date: exit_date ? new Date(exit_date) : null,
        },
        include: { user: true, branch: true },
      });

      return updated;
    });

    res.status(200).json({
      success: true,
      message: "Staff updated successfully",
      data: updatedStaff,
    });
  } catch (error) {
    console.error("Update staff error:", error);
    res.status(500).json({
      success: false,
      message: "Error updating staff",
      error: error.message,
    });
  }
};

// =================== DELETE STAFF ===================
export const deleteStaff = async (req, res) => {
  try {
    const { id } = req.params;

    const staff = await prisma.staff.findUnique({
      where: { id: Number(id) },
    });

    if (!staff) {
      return res.status(404).json({
        success: false,
        message: "Staff not found",
      });
    }

    await prisma.$transaction(async (tx) => {
      await tx.staff.delete({ where: { id: Number(id) } });
      await tx.user.delete({ where: { id: staff.user_id } });
    });

    res.status(200).json({
      success: true,
      message: "Staff deleted successfully",
    });
  } catch (error) {
    console.error("Delete staff error:", error);
    res.status(500).json({
      success: false,
      message: "Error deleting staff",
      error: error.message,
    });
  }
};

// =================== GET ALL STAFF ===================
export const getAllStaff = async (req, res) => {
  try {
    const staff = await prisma.staff.findMany({
      include: { user: true, branch: true },
      orderBy: { id: "desc" },
    });

    res.json({
      success: true,
      data: staff,
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ success: false, message: "Error fetching staff" });
  }
};

// =================== GET STAFF BY ID ===================
export const getStaffById = async (req, res) => {
  try {
    const { id } = req.params;

    const staff = await prisma.staff.findUnique({
      where: { id: Number(id) },
      include: { user: true, branch: true },
    });

    if (!staff) {
      return res.status(404).json({
        success: false,
        message: "Staff not found",
      });
    }

    res.json({
      success: true,
      data: staff,
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ success: false, message: "Error fetching staff" });
  }
};

