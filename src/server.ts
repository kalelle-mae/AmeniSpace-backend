import 'dotenv/config';
import express, { Application } from 'express';
import authRoutes from './routes/authRoutes';
import prisma from './config/prisma';

const app: Application = express();
const PORT = process.env.PORT || 5000;

// Middleware
app.use(express.json());

// Routes
app.use('/api/auth', authRoutes);

// Health Check
app.get('/health', (req, res) => {
  res.json({ success: true, message: 'AmeniSpace API is running' });
});

const start = async (): Promise<void> => {
  try {
    await prisma.$connect();
    console.log('MySQL Connected');
    app.listen(PORT, () => {
      console.log(`Server running on port ${PORT}`);
    });
  } catch (error) {
    console.error('Failed to start server:', error);
    process.exit(1);
  }
};

start();
