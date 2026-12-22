CREATE TABLE "public"."quiz_attempts" (
  "id"           bigint                         NOT NULL DEFAULT nextval('public.quiz_attempts_id_seq'::regclass),
  "user_id"      bigint                         NOT NULL,
  "quiz_id"      bigint                         NOT NULL,
  "score"        smallint                       NOT NULL,
  "passed"       boolean                        NOT NULL,
  "xp_earned"    smallint                       NOT NULL DEFAULT '0'::smallint,
  "answers_json" json                           NOT NULL,
  "completed_at" timestamp(0) without time zone NOT NULL,
  "created_at"   timestamp(0) without time zone,
  "updated_at"   timestamp(0) without time zone,
  CONSTRAINT "quiz_attempts_pkey" PRIMARY KEY (id),
  CONSTRAINT "quiz_attempts_quiz_id_foreign" FOREIGN KEY (quiz_id) REFERENCES public.quizzes(id) ON DELETE CASCADE,
  CONSTRAINT "quiz_attempts_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."quiz_attempts_id_seq" OWNED BY "public"."quiz_attempts"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."quiz_attempts" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."quiz_attempts" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."quiz_attempts" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."quiz_attempts" TO "service_role";
