CREATE TABLE "experience_kinds" (
	"id" serial PRIMARY KEY NOT NULL,
	"name" text NOT NULL,
	"sort_order" integer DEFAULT 0 NOT NULL,
	CONSTRAINT "experience_kinds_name_unique" UNIQUE("name")
);
--> statement-breakpoint
CREATE TABLE "project_categories" (
	"id" serial PRIMARY KEY NOT NULL,
	"name" text NOT NULL,
	"sort_order" integer DEFAULT 0 NOT NULL,
	CONSTRAINT "project_categories_name_unique" UNIQUE("name")
);
--> statement-breakpoint
CREATE TABLE "resume_config" (
	"id" integer PRIMARY KEY DEFAULT 1 NOT NULL,
	"summary" text DEFAULT '' NOT NULL,
	"sections" jsonb DEFAULT '[{"key":"summary","visible":true},{"key":"education","visible":true},{"key":"experience","visible":true},{"key":"skills","visible":true},{"key":"projects","visible":true}]'::jsonb NOT NULL,
	"header_fields" jsonb DEFAULT '{"phone":true,"email":true,"website":true,"github":true,"linkedin":true,"location":true}'::jsonb NOT NULL,
	"experience_ids" jsonb DEFAULT '[]'::jsonb NOT NULL,
	"education_ids" jsonb DEFAULT '[]'::jsonb NOT NULL,
	"skill_ids" jsonb DEFAULT '[]'::jsonb NOT NULL,
	"project_ids" jsonb DEFAULT '[]'::jsonb NOT NULL,
	"experience_line_indices" jsonb DEFAULT '{}'::jsonb NOT NULL,
	"project_line_indices" jsonb DEFAULT '{}'::jsonb NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "skill_categories" (
	"id" serial PRIMARY KEY NOT NULL,
	"name" text NOT NULL,
	"sort_order" integer DEFAULT 0 NOT NULL,
	CONSTRAINT "skill_categories_name_unique" UNIQUE("name")
);
--> statement-breakpoint
ALTER TABLE "profile" ALTER COLUMN "id" SET DATA TYPE integer;--> statement-breakpoint
ALTER TABLE "profile" ALTER COLUMN "id" SET DEFAULT 1;--> statement-breakpoint
ALTER TABLE "experiences" ADD COLUMN "kind_id" integer NOT NULL;--> statement-breakpoint
ALTER TABLE "projects" ADD COLUMN "category_id" integer NOT NULL;--> statement-breakpoint
ALTER TABLE "skills" ADD COLUMN "category_id" integer NOT NULL;--> statement-breakpoint
ALTER TABLE "experiences" ADD CONSTRAINT "experiences_kind_id_experience_kinds_id_fk" FOREIGN KEY ("kind_id") REFERENCES "public"."experience_kinds"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "projects" ADD CONSTRAINT "projects_category_id_project_categories_id_fk" FOREIGN KEY ("category_id") REFERENCES "public"."project_categories"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "skills" ADD CONSTRAINT "skills_category_id_skill_categories_id_fk" FOREIGN KEY ("category_id") REFERENCES "public"."skill_categories"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "experiences" DROP COLUMN "kind";--> statement-breakpoint
ALTER TABLE "profile" DROP COLUMN "resume_url";--> statement-breakpoint
ALTER TABLE "projects" DROP COLUMN "category";--> statement-breakpoint
ALTER TABLE "skills" DROP COLUMN "category";