CREATE TABLE "public"."job_batches" (
  "id"             character varying(255) NOT NULL,
  "name"           character varying(255) NOT NULL,
  "total_jobs"     integer                NOT NULL,
  "pending_jobs"   integer                NOT NULL,
  "failed_jobs"    integer                NOT NULL,
  "failed_job_ids" text                   NOT NULL,
  "options"        text,
  "cancelled_at"   integer,
  "created_at"     integer                NOT NULL,
  "finished_at"    integer,
  CONSTRAINT "job_batches_pkey" PRIMARY KEY (id)
);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."job_batches" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."job_batches" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."job_batches" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."job_batches" TO "service_role";
