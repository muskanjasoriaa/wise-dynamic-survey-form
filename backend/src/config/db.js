import { Pool } from 'pg';
import dotenv from 'dotenv';

dotenv.config();

const connectionString = process.env.DATABASE_URL || process.env.PG_CONNECTION_STRING;

const shouldUseSsl =
  process.env.DATABASE_SSL === 'true' ||
  (process.env.DATABASE_SSL !== 'false' &&
    Boolean(connectionString) &&
    /sslmode=require|\.render\.com|\.rlwy\.net|\.neon\.tech|\.supabase\.co/i.test(connectionString));

const pool = new Pool(
  connectionString
    ? {
        connectionString,
        ...(shouldUseSsl ? { ssl: { rejectUnauthorized: false } } : {}),
      }
    : {
        host: process.env.DB_HOST || process.env.PGHOST || 'localhost',
        port: Number(process.env.DB_PORT || process.env.PGPORT || 5432),
        database: process.env.DB_NAME || process.env.PGDATABASE || 'wise_survey',
        user: process.env.DB_USER || process.env.PGUSER,
        password: process.env.DB_PASSWORD || process.env.PGPASSWORD,
      }
);

pool.on('error', (error) => {
  console.error('Unexpected Postgres client error', error);
});

export default pool;
