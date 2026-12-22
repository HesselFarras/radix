CREATE TABLE "public"."question_options" (
  "id"          bigint                         NOT NULL DEFAULT nextval('public.question_options_id_seq'::regclass),
  "question_id" bigint                         NOT NULL,
  "option_text" text                           NOT NULL,
  "is_correct"  boolean                        NOT NULL DEFAULT false,
  "sort_order"  smallint                       NOT NULL,
  "created_at"  timestamp(0) without time zone,
  "updated_at"  timestamp(0) without time zone,
  CONSTRAINT "question_options_pkey" PRIMARY KEY (id),
  CONSTRAINT "question_options_question_id_foreign" FOREIGN KEY (question_id) REFERENCES public.questions(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."question_options_id_seq" OWNED BY "public"."question_options"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."question_options" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."question_options" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."question_options" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."question_options" TO "service_role";
