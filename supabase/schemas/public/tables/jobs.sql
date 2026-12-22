CREATE TABLE "public"."jobs" (
  "id"           bigint                 NOT NULL DEFAULT nextval('public.jobs_id_seq'::regclass),
  "queue"        character varying(255) NOT NULL,
  "payload"      text                   NOT NULL,
  "attempts"     smallint               NOT NULL,
  "reserved_at"  integer,
  "available_at" integer                NOT NULL,
  "created_at"   integer                NOT NULL,
  CONSTRAINT "jobs_pkey" PRIMARY KEY (id)
);

ALTER SEQUENCE "public"."jobs_id_seq" OWNED BY "public"."jobs"."id";

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."jobs" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."jobs" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."jobs" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."jobs" TO "service_role";
