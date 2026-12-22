CREATE TABLE "public"."quizzes" (
  "id"            bigint                         NOT NULL DEFAULT nextval('public.quizzes_id_seq'::regclass),
  "module_id"     bigint                         NOT NULL,
  "title"         character varying(255)         NOT NULL,
  "passing_score" smallint                       NOT NULL DEFAULT '70'::smallint,
  "max_xp"        smallint                       NOT NULL DEFAULT '100'::smallint,
  "is_published"  boolean                        NOT NULL DEFAULT false,
  "created_at"    timestamp(0) without time zone,
  "updated_at"    timestamp(0) without time zone,
  CONSTRAINT "quizzes_module_id_foreign" FOREIGN KEY (module_id) REFERENCES public.modules(id) ON DELETE CASCADE,
  CONSTRAINT "quizzes_pkey" PRIMARY KEY (id)
);

ALTER SEQUENCE "public"."quizzes_id_seq" OWNED BY "public"."quizzes"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."quizzes" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."quizzes" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."quizzes" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."quizzes" TO "service_role";
