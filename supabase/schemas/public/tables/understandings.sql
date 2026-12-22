CREATE TABLE "public"."understandings" (
  "id"            bigint                         NOT NULL DEFAULT nextval('public.understandings_id_seq'::regclass),
  "topic_id"      bigint                         NOT NULL,
  "title"         character varying(255)         NOT NULL DEFAULT 'Check Your Understanding'::character varying,
  "passing_score" smallint                       NOT NULL DEFAULT '70'::smallint,
  "created_at"    timestamp(0) without time zone,
  "updated_at"    timestamp(0) without time zone,
  CONSTRAINT "understandings_pkey" PRIMARY KEY (id),
  CONSTRAINT "understandings_topic_id_foreign" FOREIGN KEY (topic_id) REFERENCES public.topics(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."understandings_id_seq" OWNED BY "public"."understandings"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understandings" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."understandings" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understandings" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."understandings" TO "service_role";
