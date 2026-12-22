CREATE TABLE "public"."understanding_questions" (
  "id"               bigint                         NOT NULL DEFAULT nextval('public.understanding_questions_id_seq'::regclass),
  "understanding_id" bigint                         NOT NULL,
  "type"             character varying(255)         NOT NULL DEFAULT 'multiple_choice'::character varying,
  "question"         text                           NOT NULL,
  "explanation"      text,
  "points"           smallint                       NOT NULL DEFAULT '1'::smallint,
  "sort_order"       smallint                       NOT NULL,
  "created_at"       timestamp(0) without time zone,
  "updated_at"       timestamp(0) without time zone,
  CONSTRAINT "understanding_questions_pkey" PRIMARY KEY (id),
  CONSTRAINT "understanding_questions_understanding_id_foreign" FOREIGN KEY (understanding_id) REFERENCES public.understandings(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."understanding_questions_id_seq" OWNED BY "public"."understanding_questions"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understanding_questions" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."understanding_questions" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understanding_questions" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understanding_questions" TO "service_role";
