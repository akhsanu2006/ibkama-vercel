import { drizzle } from "drizzle-orm/node-postgres";
import { Pool } from "pg";
import * as schema from "./schema";

const databaseUrl = process.env.DATABASE_URL;

const globalForDb = globalThis as unknown as {
  __ibkamaPool?: Pool;
};

function createPool(connectionString: string): Pool {
  // Supabase direct/pooler connections require TLS; rejectUnauthorized: false matches Supavisor pooler certs on serverless.
  const isSupabase = /supabase\.co|pooler\.supabase\.com/i.test(connectionString);
  return new Pool({
    connectionString,
    // Keep pool small for Vercel serverless + Supabase pooler.
    max: 5,
    idleTimeoutMillis: 30_000,
    connectionTimeoutMillis: 10_000,
    ...(isSupabase ? { ssl: { rejectUnauthorized: false } } : {}),
  });
}

// Defer missing-DATABASE_URL error until query time so static builds do not crash at import.
const missingPool = {
  query: () => Promise.reject(new Error("DATABASE_URL belum diatur")),
  connect: () => Promise.reject(new Error("DATABASE_URL belum diatur")),
} as unknown as Pool;

const pool = databaseUrl ? (globalForDb.__ibkamaPool ?? createPool(databaseUrl)) : missingPool;

if (databaseUrl && process.env.NODE_ENV !== "production") {
  globalForDb.__ibkamaPool = pool;
}

export const db = drizzle(pool, { schema });
export { schema };