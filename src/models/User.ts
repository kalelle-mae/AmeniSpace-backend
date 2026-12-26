import mongoose, { Document, Schema } from 'mongoose';

export interface User extends Document {
    first_name: string;
    last_name: string;
    email: string;
    password_hash: string | null;
    platform_role: 'superadmin' | null;
    account_status: 'active' | 'pending' | 'suspended'| 'deactivated',
    email_verified_at: Date | null;
    created_at: Date;
    updated_at: Date;
}

const UserSchema = new Schema<IUser>(
    {
        first_name: {
            type: String,
            required: true,
            trim: true,
            maxlength: 80,
        },
        last_name: {
            type: String,
            required: true,
            trim: true,
            maxlength: 80, 
        },
        email: {
            type: String,
            required: true,
            unique: true,
            lowercase: true,
            trim: true,
            maxlength: 255
        },
    }
);