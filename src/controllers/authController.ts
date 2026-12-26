import { Request, Response } from 'express';
import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import prisma from '../config/prisma';

const generateToken = (id: bigint): string => {
  return jwt.sign(
    { id: id.toString() },
    process.env.JWT_SECRET as string,
    { expiresIn: '7d' }
  );
};

// @desc    Register user
// @route   POST /api/auth/register
// @access  Public
export const register = async (req: Request, res: Response): Promise<void> => {
  try {
    const { first_name, last_name, email, password } = req.body;

    if (!first_name || !last_name || !email || !password) {
      res.status(400).json({ success: false, message: 'Please fill in all fields' });
      return;
    }

    const existingUser = await prisma.user.findUnique({ where: { email } });
    if (existingUser) {
      res.status(400).json({ success: false, message: 'Email already in use' });
      return;
    }

    const salt = await bcrypt.genSalt(10);
    const password_hash = await bcrypt.hash(password, salt);

    const user = await prisma.user.create({
      data: {
        first_name,
        last_name,
        email,
        password_hash,
      },
    });

    const token = generateToken(user.user_id);

    res.status(201).json({
      success: true,
      data: {
        id: user.user_id.toString(),
        first_name: user.first_name,
        last_name: user.last_name,
        email: user.email,
        account_status: user.account_status,
        token,
      },
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ success: false, message: 'Server error' });
  }
};

// @desc    Login user
// @route   POST /api/auth/login
// @access  Public
export const login = async (req: Request, res: Response): Promise<void> => {
  try {
    const { email, password } = req.body;

    if (!email || !password) {
      res.status(400).json({ success: false, message: 'Please provide email and password' });
      return;
    }

    const user = await prisma.user.findUnique({ where: { email } });
    if (!user || !user.password_hash) {
      res.status(401).json({ success: false, message: 'Invalid credentials' });
      return;
    }

    const isMatch = await bcrypt.compare(password, user.password_hash);
    if (!isMatch) {
      res.status(401).json({ success: false, message: 'Invalid credentials' });
      return;
    }

    const token = generateToken(user.user_id);

    res.json({
      success: true,
      data: {
        id: user.user_id.toString(),
        first_name: user.first_name,
        last_name: user.last_name,
        email: user.email,
        account_status: user.account_status,
        token,
      },
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
};

// @desc    Get current logged in user
// @route   GET /api/auth/me
// @access  Private
export const getMe = async (req: Request, res: Response): Promise<void> => {
  try {
    const user = req.user;
    res.json({
      success: true,
      data: {
        user_id: user?.user_id.toString(),
        first_name: user?.first_name,
        last_name: user?.last_name,
        email: user?.email,
        platform_role: user?.platform_role,
        account_status: user?.account_status,
        email_verified_at: user?.email_verified_at,
        created_at: user?.created_at,
        updated_at: user?.updated_at,
      },
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ success: false, message: 'Server error' });
  }
};