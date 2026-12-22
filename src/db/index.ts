import { drizzle } from "drizzle-orm/node-postgres";
import { Pool } from "pg";
import * as schema from "./schema";

const databaseUrl = process.env.DATABASE_URL;

if (!databaseUrl) {
  throw new Error("DATABASE_URL belum diatur");
}

const globalForDb = globalThis as unknown as {
  __ibkamaPool?: Pool;
};

const pool =
  globalForDb.__ibkamaPool ??
  new Pool({
    connectionString: databaseUrl,
    max: 10,
  });

if (process.env.NODE_ENV !== "production") {
  globalForDb.__ibkamaPool = pool;
}

export const db = drizzle(pool, { schema });
export { schema };