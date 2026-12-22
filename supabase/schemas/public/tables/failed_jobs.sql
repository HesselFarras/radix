CREATE TABLE "public"."failed_jobs" (
  "id"         bigint                         NOT NULL DEFAULT nextval('public.failed_jobs_id_seq'::regclass),
  "uuid"       character varying(255)         NOT NULL,
  "connection" character varying(255)         NOT NULL,
  "queue"      character varying(255)         NOT NULL,
  "payload"    text                           NOT NULL,
  "exception"  text                           NOT NULL,
  "failed_at"  timestamp(0) without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "failed_jobs_pkey" PRIMARY KEY (id),
  CONSTRAINT "failed_jobs_uuid_unique" UNIQUE (uuid)
);

ALTER SEQUENCE "public"."failed_jobs_id_seq" OWNED BY "public"."failed_jobs"."id";

CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (CONNECTION, queue, failed_at);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."failed_jobs" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."failed_jobs" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."failed_jobs" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."failed_jobs" TO "service_role";
