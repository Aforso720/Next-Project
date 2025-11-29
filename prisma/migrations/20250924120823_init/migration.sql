-- CreateEnum
CREATE TYPE "public"."StatusSubmission" AS ENUM ('PENDING', 'RUNNING', 'PASSED', 'FAILED', 'ERROR');

-- CreateEnum
CREATE TYPE "public"."Checker" AS ENUM ('INTERNAL', 'EXTERNAL_STEPIK', 'LTI');

-- CreateEnum
CREATE TYPE "public"."Status" AS ENUM ('DRAFT', 'PUBLISHED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "public"."State" AS ENUM ('PENDING', 'APPROVED', 'REJECTED');

-- CreateEnum
CREATE TYPE "public"."Role" AS ENUM ('USER', 'ADMIN');

-- CreateTable
CREATE TABLE "public"."users" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "passwordHash" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "avatar_url" TEXT,
    "role" "public"."Role" NOT NULL DEFAULT 'USER',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "team_id" TEXT NOT NULL,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."team" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "status" "public"."State" NOT NULL DEFAULT 'PENDING',
    "name" TEXT NOT NULL,
    "avatar_url" TEXT,
    "leader_user_id" TEXT NOT NULL,
    "description" TEXT,

    CONSTRAINT "team_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."course" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "status" "public"."Status" NOT NULL DEFAULT 'DRAFT',
    "author_id" TEXT NOT NULL,

    CONSTRAINT "course_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."course_section" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "course_id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "order" INTEGER NOT NULL,

    CONSTRAINT "course_section_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."theory" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "section_id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "content_md" TEXT NOT NULL,
    "order" INTEGER NOT NULL,

    CONSTRAINT "theory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."practice_task" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "section_id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "statement_md" TEXT NOT NULL,
    "checker_kind" "public"."Checker" NOT NULL,
    "max_score" INTEGER NOT NULL,
    "timeLimitMs" INTEGER,
    "memoryLimitMb" INTEGER,
    "externalRef" TEXT,
    "order" INTEGER NOT NULL,

    CONSTRAINT "practice_task_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."submission" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "task_id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "payloadJson" JSONB NOT NULL,
    "status" "public"."StatusSubmission" NOT NULL,
    "score" INTEGER,
    "externalAttemptId" TEXT,
    "externalSubmissionId" TEXT,

    CONSTRAINT "submission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."enrollment" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "course_id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "progressPct" INTEGER NOT NULL,

    CONSTRAINT "enrollment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."library_theory" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "slug" TEXT NOT NULL,
    "status" "public"."Status" NOT NULL DEFAULT 'DRAFT',
    "title" TEXT NOT NULL,
    "content_md" TEXT NOT NULL,

    CONSTRAINT "library_theory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."library_practice" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "title" TEXT NOT NULL,
    "statement_md" TEXT NOT NULL,
    "checker_kind" "public"."Checker" NOT NULL,
    "max_score" INTEGER NOT NULL,
    "timeLimitMs" INTEGER,
    "memoryLimitMb" INTEGER,
    "externalRef" TEXT,
    "slug" TEXT NOT NULL,
    "status" "public"."Status" NOT NULL DEFAULT 'DRAFT',

    CONSTRAINT "library_practice_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "public"."users"("email");

-- CreateIndex
CREATE UNIQUE INDEX "team_name_key" ON "public"."team"("name");

-- CreateIndex
CREATE UNIQUE INDEX "course_slug_key" ON "public"."course"("slug");

-- CreateIndex
CREATE INDEX "course_status_idx" ON "public"."course"("status");

-- CreateIndex
CREATE INDEX "course_section_course_id_order_idx" ON "public"."course_section"("course_id", "order");

-- CreateIndex
CREATE UNIQUE INDEX "course_section_course_id_order_key" ON "public"."course_section"("course_id", "order");

-- CreateIndex
CREATE INDEX "theory_section_id_order_idx" ON "public"."theory"("section_id", "order");

-- CreateIndex
CREATE UNIQUE INDEX "theory_section_id_order_key" ON "public"."theory"("section_id", "order");

-- CreateIndex
CREATE INDEX "practice_task_section_id_order_idx" ON "public"."practice_task"("section_id", "order");

-- CreateIndex
CREATE UNIQUE INDEX "practice_task_section_id_order_key" ON "public"."practice_task"("section_id", "order");

-- CreateIndex
CREATE INDEX "submission_task_id_user_id_created_at_idx" ON "public"."submission"("task_id", "user_id", "created_at");

-- CreateIndex
CREATE INDEX "submission_status_idx" ON "public"."submission"("status");

-- CreateIndex
CREATE INDEX "enrollment_course_id_idx" ON "public"."enrollment"("course_id");

-- CreateIndex
CREATE INDEX "enrollment_user_id_idx" ON "public"."enrollment"("user_id");

-- CreateIndex
CREATE UNIQUE INDEX "enrollment_user_id_course_id_key" ON "public"."enrollment"("user_id", "course_id");

-- CreateIndex
CREATE UNIQUE INDEX "library_theory_slug_key" ON "public"."library_theory"("slug");

-- CreateIndex
CREATE INDEX "library_theory_status_idx" ON "public"."library_theory"("status");

-- CreateIndex
CREATE UNIQUE INDEX "library_practice_slug_key" ON "public"."library_practice"("slug");

-- CreateIndex
CREATE INDEX "library_practice_status_idx" ON "public"."library_practice"("status");

-- AddForeignKey
ALTER TABLE "public"."users" ADD CONSTRAINT "users_team_id_fkey" FOREIGN KEY ("team_id") REFERENCES "public"."team"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."course" ADD CONSTRAINT "course_author_id_fkey" FOREIGN KEY ("author_id") REFERENCES "public"."users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."course_section" ADD CONSTRAINT "course_section_course_id_fkey" FOREIGN KEY ("course_id") REFERENCES "public"."course"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."theory" ADD CONSTRAINT "theory_section_id_fkey" FOREIGN KEY ("section_id") REFERENCES "public"."course_section"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."practice_task" ADD CONSTRAINT "practice_task_section_id_fkey" FOREIGN KEY ("section_id") REFERENCES "public"."course_section"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."submission" ADD CONSTRAINT "submission_task_id_fkey" FOREIGN KEY ("task_id") REFERENCES "public"."practice_task"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."submission" ADD CONSTRAINT "submission_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."enrollment" ADD CONSTRAINT "enrollment_course_id_fkey" FOREIGN KEY ("course_id") REFERENCES "public"."course"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."enrollment" ADD CONSTRAINT "enrollment_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
