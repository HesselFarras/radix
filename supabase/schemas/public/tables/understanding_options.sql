CREATE TABLE "public"."understanding_options" (
  "id"                        bigint                         NOT NULL DEFAULT nextval('public.understanding_options_id_seq'::regclass),
  "understanding_question_id" bigint                         NOT NULL,
  "option_text"               text                           NOT NULL,
  "is_correct"                boolean                        NOT NULL DEFAULT false,
  "sort_order"                smallint                       NOT NULL,
  "created_at"                timestamp(0) without time zone,
  "updated_at"                timestamp(0) without time zone,
  CONSTRAINT "understanding_options_pkey" PRIMARY KEY (id),
  CONSTRAINT "understanding_options_understanding_question_id_foreign" FOREIGN KEY (understanding_question_id) REFERENCES public.understanding_questions(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."understanding_options_id_seq" OWNED BY "public"."understanding_options"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understanding_options" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."understanding_options" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understanding_options" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understanding_options" TO "service_role";
