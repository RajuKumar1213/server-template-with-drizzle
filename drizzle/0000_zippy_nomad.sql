CREATE TABLE "delivery_record" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"mess_id" uuid NOT NULL,
	"student_id" uuid NOT NULL,
	"delivery_date" date NOT NULL,
	"breakfast" boolean DEFAULT false,
	"breakfast_at" timestamp with time zone,
	"lunch" boolean DEFAULT false,
	"lunch_at" timestamp with time zone,
	"dinner" boolean DEFAULT false,
	"dinner_at" timestamp with time zone,
	"marked_by" uuid,
	"created_at" timestamp with time zone DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "mess" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"name" text NOT NULL,
	"owner_id" uuid NOT NULL,
	"city" text,
	"timezone" text DEFAULT 'Asia/Kolkata',
	"meal_types" text[] DEFAULT '{"BREAKFAST","LUNCH","DINNER"}',
	"plan" text DEFAULT 'FREE',
	"plan_valid_till" date,
	"is_active" boolean DEFAULT true,
	"created_at" timestamp with time zone DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "notification_log" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid NOT NULL,
	"channel" text,
	"title" text,
	"message" text,
	"status" text DEFAULT 'SENT',
	"created_at" timestamp with time zone DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "student_profile" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid NOT NULL,
	"mess_id" uuid NOT NULL,
	"room_no" text,
	"joining_date" date,
	"meal_plan" text DEFAULT 'FULL',
	"is_active" boolean DEFAULT true,
	"created_at" timestamp with time zone DEFAULT now(),
	CONSTRAINT "student_profile_user_id_unique" UNIQUE("user_id")
);
--> statement-breakpoint
CREATE TABLE "users" (
	"id" uuid PRIMARY KEY NOT NULL,
	"name" text NOT NULL,
	"role" text NOT NULL,
	"mess_id" uuid,
	"is_active" boolean DEFAULT true,
	"created_at" timestamp with time zone DEFAULT now()
);
--> statement-breakpoint
CREATE UNIQUE INDEX "uniq_student_day" ON "delivery_record" USING btree ("student_id","delivery_date");