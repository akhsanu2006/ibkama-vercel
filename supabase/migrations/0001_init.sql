-- IBKAMA UMY - PostgreSQL / Supabase Initial Schema Migration
-- Matches src/db/schema.ts (all 23 tables, PKs, FKs, unique constraints, and indexes).
-- Idempotent: safe to run multiple times.

-- ---------------------------------------------------------------- ORGANISASI
CREATE TABLE IF NOT EXISTS "organization" (
  "id" text PRIMARY KEY NOT NULL DEFAULT 'main',
  "name" text NOT NULL,
  "short_name" text NOT NULL,
  "tagline" text NOT NULL,
  "description" text NOT NULL,
  "history" text NOT NULL,
  "vision" text NOT NULL,
  "missions" jsonb NOT NULL,
  "goals" text NOT NULL,
  "values" jsonb NOT NULL,
  "address" text,
  "email" text,
  "phone" text,
  "whatsapp" text,
  "instagram_handle" text,
  "instagram_url" text,
  "wa_channel_name" text,
  "wa_channel_url" text,
  "website" text,
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------------- PERIODE
CREATE TABLE IF NOT EXISTS "periods" (
  "id" text PRIMARY KEY NOT NULL,
  "name" text NOT NULL UNIQUE,
  "start_year" integer NOT NULL,
  "end_year" integer NOT NULL,
  "status" text NOT NULL DEFAULT 'draft',
  "description" text,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "periods_status_idx" ON "periods" ("status");

-- ------------------------------------------------------------------ PENGGUNA
CREATE TABLE IF NOT EXISTS "users" (
  "id" text PRIMARY KEY NOT NULL,
  "name" text NOT NULL,
  "email" text NOT NULL UNIQUE,
  "password_hash" text NOT NULL,
  "role" text NOT NULL DEFAULT 'admin',
  "admin_position" text,
  "permissions" jsonb,
  "is_active" boolean NOT NULL DEFAULT true,
  "session_version" integer NOT NULL DEFAULT 0,
  "period_id" text REFERENCES "periods"("id") ON DELETE SET NULL,
  "member_id" text,
  "last_login_at" timestamp with time zone,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS "auth_attempts" (
  "key" text PRIMARY KEY NOT NULL,
  "count" integer NOT NULL DEFAULT 0,
  "window_start" bigint NOT NULL,
  "locked_until" bigint
);

-- --------------------------------------------------------------------- MEDIA
CREATE TABLE IF NOT EXISTS "media" (
  "id" text PRIMARY KEY NOT NULL,
  "kind" text NOT NULL,
  "path" text NOT NULL,
  "original_name" text NOT NULL,
  "mime" text NOT NULL,
  "size" integer NOT NULL,
  "period_id" text REFERENCES "periods"("id"),
  "visibility" text NOT NULL DEFAULT 'public',
  "owner_type" text,
  "owner_id" text,
  "uploaded_by" text REFERENCES "users"("id"),
  "created_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "media_period_idx" ON "media" ("period_id");

-- --------------------------------------------------- DIVISI, JABATAN, ANGGOTA
CREATE TABLE IF NOT EXISTS "divisions" (
  "id" text PRIMARY KEY NOT NULL,
  "period_id" text NOT NULL REFERENCES "periods"("id"),
  "name" text NOT NULL,
  "description" text,
  "sort_order" integer NOT NULL DEFAULT 0,
  "created_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "divisions_period_idx" ON "divisions" ("period_id");
CREATE UNIQUE INDEX IF NOT EXISTS "divisions_period_name_uq" ON "divisions" ("period_id", "name");

CREATE TABLE IF NOT EXISTS "positions" (
  "id" text PRIMARY KEY NOT NULL,
  "name" text NOT NULL UNIQUE,
  "category" text NOT NULL,
  "sort_order" integer NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS "members" (
  "id" text PRIMARY KEY NOT NULL,
  "period_id" text NOT NULL REFERENCES "periods"("id"),
  "position_id" text REFERENCES "positions"("id"),
  "division_id" text REFERENCES "divisions"("id"),
  "name" text NOT NULL,
  "photo_media_id" text REFERENCES "media"("id"),
  "study_program" text,
  "cohort" text,
  "bio" text,
  "status" text NOT NULL DEFAULT 'active',
  "is_public" boolean NOT NULL DEFAULT true,
  "student_id" text,
  "email" text,
  "phone" text,
  "scholarship_type" text,
  "internal_notes" text,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "members_period_idx" ON "members" ("period_id");
CREATE INDEX IF NOT EXISTS "members_division_idx" ON "members" ("division_id");

-- ------------------------------------------------------------ PROGRAM KERJA
CREATE TABLE IF NOT EXISTS "programs" (
  "id" text PRIMARY KEY NOT NULL,
  "period_id" text NOT NULL REFERENCES "periods"("id"),
  "division_id" text REFERENCES "divisions"("id"),
  "pic_member_id" text REFERENCES "members"("id"),
  "name" text NOT NULL,
  "description" text,
  "background" text,
  "target" text,
  "start_date" text,
  "end_date" text,
  "time_note" text,
  "location" text,
  "status" text NOT NULL DEFAULT 'planned',
  "participant_count" integer,
  "output" text,
  "report_url" text,
  "supporting_url" text,
  "archive_media_id" text REFERENCES "media"("id"),
  "archive_url" text,
  "document_media_id" text REFERENCES "media"("id"),
  "document_url" text,
  "documentation_media_id" text REFERENCES "media"("id"),
  "documentation_url" text,
  "is_public" boolean NOT NULL DEFAULT true,
  "attendance_code" text,
  "attendance_open" boolean NOT NULL DEFAULT false,
  "attendance_require_signature" boolean NOT NULL DEFAULT true,
  "attendance_require_photo" boolean NOT NULL DEFAULT true,
  "attendance_closes_at" bigint,
  "attendance_registered_only" boolean NOT NULL DEFAULT false,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "programs_period_idx" ON "programs" ("period_id");
CREATE UNIQUE INDEX IF NOT EXISTS "programs_attendance_code_uq" ON "programs" ("attendance_code");

CREATE TABLE IF NOT EXISTS "program_participants" (
  "id" text PRIMARY KEY NOT NULL,
  "program_id" text NOT NULL REFERENCES "programs"("id") ON DELETE CASCADE,
  "name" text NOT NULL,
  "identifier" text,
  "study_program" text,
  "created_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "program_participants_program_idx" ON "program_participants" ("program_id");

CREATE TABLE IF NOT EXISTS "program_attendances" (
  "id" text PRIMARY KEY NOT NULL,
  "program_id" text NOT NULL REFERENCES "programs"("id") ON DELETE CASCADE,
  "period_id" text NOT NULL REFERENCES "periods"("id"),
  "participant_id" text REFERENCES "program_participants"("id"),
  "name" text NOT NULL,
  "identifier" text NOT NULL,
  "study_program" text,
  "cohort" text,
  "note" text,
  "signature_media_id" text REFERENCES "media"("id"),
  "photo_media_id" text REFERENCES "media"("id"),
  "device_info" text,
  "checked_in_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "program_attendances_program_idx" ON "program_attendances" ("program_id");
CREATE UNIQUE INDEX IF NOT EXISTS "program_attendances_program_identifier_uq" ON "program_attendances" ("program_id", "identifier");

-- --------------------------------------------------------------------- EVENT
CREATE TABLE IF NOT EXISTS "events" (
  "id" text PRIMARY KEY NOT NULL,
  "period_id" text NOT NULL REFERENCES "periods"("id"),
  "program_id" text REFERENCES "programs"("id"),
  "name" text NOT NULL,
  "description" text,
  "date" text NOT NULL,
  "start_time" text,
  "end_time" text,
  "location" text,
  "organizer" text,
  "contact_person" text,
  "poster_media_id" text REFERENCES "media"("id"),
  "registration_url" text,
  "status" text NOT NULL DEFAULT 'upcoming',
  "is_public" boolean NOT NULL DEFAULT true,
  "attendance_code" text UNIQUE,
  "attendance_open" boolean NOT NULL DEFAULT false,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "events_period_idx" ON "events" ("period_id");
CREATE INDEX IF NOT EXISTS "events_date_idx" ON "events" ("date");

CREATE TABLE IF NOT EXISTS "event_participants" (
  "id" text PRIMARY KEY NOT NULL,
  "event_id" text NOT NULL REFERENCES "events"("id") ON DELETE CASCADE,
  "name" text NOT NULL,
  "identifier" text,
  "study_program" text,
  "created_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "event_participants_event_idx" ON "event_participants" ("event_id");

CREATE TABLE IF NOT EXISTS "attendances" (
  "id" text PRIMARY KEY NOT NULL,
  "event_id" text NOT NULL REFERENCES "events"("id") ON DELETE CASCADE,
  "period_id" text NOT NULL REFERENCES "periods"("id"),
  "participant_id" text REFERENCES "event_participants"("id"),
  "name" text NOT NULL,
  "identifier" text NOT NULL,
  "study_program" text,
  "cohort" text,
  "note" text,
  "checked_in_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "attendances_event_idx" ON "attendances" ("event_id");
CREATE UNIQUE INDEX IF NOT EXISTS "attendances_event_identifier_uq" ON "attendances" ("event_id", "identifier");

-- ------------------------------------------------ ARSIP, DOKUMEN, DOKUMENTASI
CREATE TABLE IF NOT EXISTS "archive_categories" (
  "id" text PRIMARY KEY NOT NULL,
  "name" text NOT NULL UNIQUE,
  "slug" text NOT NULL UNIQUE,
  "description" text,
  "sort_order" integer NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS "archive_entries" (
  "id" text PRIMARY KEY NOT NULL,
  "period_id" text NOT NULL REFERENCES "periods"("id"),
  "category_id" text NOT NULL REFERENCES "archive_categories"("id"),
  "title" text NOT NULL,
  "description" text,
  "program_id" text REFERENCES "programs"("id"),
  "event_id" text REFERENCES "events"("id"),
  "is_public" boolean NOT NULL DEFAULT true,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "archive_entries_period_idx" ON "archive_entries" ("period_id");
CREATE INDEX IF NOT EXISTS "archive_entries_category_idx" ON "archive_entries" ("category_id");

CREATE TABLE IF NOT EXISTS "documents" (
  "id" text PRIMARY KEY NOT NULL,
  "period_id" text NOT NULL REFERENCES "periods"("id"),
  "category_id" text REFERENCES "archive_categories"("id"),
  "archive_entry_id" text REFERENCES "archive_entries"("id"),
  "title" text NOT NULL,
  "description" text,
  "media_id" text REFERENCES "media"("id"),
  "external_url" text,
  "visibility" text NOT NULL DEFAULT 'internal',
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "documents_period_idx" ON "documents" ("period_id");

CREATE TABLE IF NOT EXISTS "gallery_items" (
  "id" text PRIMARY KEY NOT NULL,
  "period_id" text NOT NULL REFERENCES "periods"("id"),
  "event_id" text REFERENCES "events"("id"),
  "program_id" text REFERENCES "programs"("id"),
  "media_id" text NOT NULL REFERENCES "media"("id"),
  "title" text,
  "caption" text,
  "is_public" boolean NOT NULL DEFAULT true,
  "created_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "gallery_period_idx" ON "gallery_items" ("period_id");

-- ------------------------------------------------------- RIWAYAT KETUA UMUM
CREATE TABLE IF NOT EXISTS "leadership_history" (
  "id" text PRIMARY KEY NOT NULL,
  "period_id" text NOT NULL UNIQUE REFERENCES "periods"("id"),
  "member_id" text REFERENCES "members"("id"),
  "chair_name" text NOT NULL,
  "photo_media_id" text REFERENCES "media"("id"),
  "profile" text,
  "period_info" text,
  "achievements" text,
  "documentation_url" text,
  "is_public" boolean NOT NULL DEFAULT true,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------------- BERITA
CREATE TABLE IF NOT EXISTS "news" (
  "id" text PRIMARY KEY NOT NULL,
  "category" text NOT NULL DEFAULT 'kabar',
  "title" text NOT NULL,
  "person_name" text,
  "level" text,
  "summary" text,
  "body" text,
  "cover_media_id" text REFERENCES "media"("id"),
  "date" text,
  "source_url" text,
  "is_public" boolean NOT NULL DEFAULT true,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS "news_category_idx" ON "news" ("category");
CREATE INDEX IF NOT EXISTS "news_date_idx" ON "news" ("date");

-- ------------------------------------------------------- ANGKA PENCAPAIAN
CREATE TABLE IF NOT EXISTS "highlights" (
  "id" text PRIMARY KEY NOT NULL,
  "label" text NOT NULL,
  "source" text NOT NULL DEFAULT 'manual',
  "value" integer,
  "display_text" text,
  "suffix" text,
  "sort_order" integer NOT NULL DEFAULT 0,
  "is_public" boolean NOT NULL DEFAULT true,
  "created_at" timestamp with time zone NOT NULL DEFAULT now()
);

-- --------------------------------------------------------------- MEDIA SITUS
CREATE TABLE IF NOT EXISTS "site_media" (
  "key" text PRIMARY KEY NOT NULL,
  "media_id" text NOT NULL REFERENCES "media"("id"),
  "updated_by" text REFERENCES "users"("id"),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------- INTEGRASI
CREATE TABLE IF NOT EXISTS "integrations" (
  "key" text PRIMARY KEY NOT NULL,
  "label" text NOT NULL,
  "url" text,
  "embed_url" text,
  "enabled" boolean NOT NULL DEFAULT false,
  "updated_at" timestamp with time zone NOT NULL DEFAULT now()
);
