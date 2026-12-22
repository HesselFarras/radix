CREATE TABLE "public"."understanding_attempts" (
  "id"               bigint                         NOT NULL DEFAULT nextval('public.understanding_attempts_id_seq'::regclass),
  "user_id"          bigint                         NOT NULL,
  "understanding_id" bigint                         NOT NULL,
  "score"            smallint                       NOT NULL,
  "passed"           boolean                        NOT NULL,
  "answers_json"     json                           NOT NULL,
  "completed_at"     timestamp(0) without time zone NOT NULL,
  "created_at"       timestamp(0) without time zone,
  "updated_at"       timestamp(0) without time zone,
  CONSTRAINT "understanding_attempts_pkey" PRIMARY KEY (id),
  CONSTRAINT "understanding_attempts_understanding_id_foreign" FOREIGN KEY (understanding_id) REFERENCES public.understandings(id) ON DELETE CASCADE,
  CONSTRAINT "understanding_attempts_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."understanding_attempts_id_seq" OWNED BY "public"."understanding_attempts"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understanding_attempts" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."understanding_attempts" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understanding_attempts" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understanding_attempts" TO "service_role";
