CREATE TABLE "public"."topic_progress" (
  "id"           bigint                         NOT NULL DEFAULT nextval('public.topic_progress_id_seq'::regclass),
  "user_id"      bigint                         NOT NULL,
  "topic_id"     bigint                         NOT NULL,
  "completed_at" timestamp(0) without time zone,
  "last_read_at" timestamp(0) without time zone,
  "created_at"   timestamp(0) without time zone,
  "updated_at"   timestamp(0) without time zone,
  CONSTRAINT "topic_progress_pkey" PRIMARY KEY (id),
  CONSTRAINT "topic_progress_user_id_topic_id_unique" UNIQUE (user_id, topic_id),
  CONSTRAINT "topic_progress_topic_id_foreign" FOREIGN KEY (topic_id) REFERENCES public.topics(id) ON DELETE CASCADE,
  CONSTRAINT "topic_progress_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."topic_progress_id_seq" OWNED BY "public"."topic_progress"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."topic_progress" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."topic_progress" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."topic_progress" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."topic_progress" TO "service_role";
