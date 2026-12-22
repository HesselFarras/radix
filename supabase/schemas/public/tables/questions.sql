CREATE TABLE "public"."questions" (
  "id"          bigint                         NOT NULL DEFAULT nextval('public.questions_id_seq'::regclass),
  "quiz_id"     bigint                         NOT NULL,
  "type"        character varying(255)         NOT NULL DEFAULT 'multiple_choice'::character varying,
  "question"    text                           NOT NULL,
  "explanation" text,
  "points"      smallint                       NOT NULL DEFAULT '1'::smallint,
  "sort_order"  smallint                       NOT NULL,
  "created_at"  timestamp(0) without time zone,
  "updated_at"  timestamp(0) without time zone,
  CONSTRAINT "questions_pkey" PRIMARY KEY (id),
  CONSTRAINT "questions_quiz_id_foreign" FOREIGN KEY (quiz_id) REFERENCES public.quizzes(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."questions_id_seq" OWNED BY "public"."questions"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."questions" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."questions" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."questions" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."questions" TO "service_role";
