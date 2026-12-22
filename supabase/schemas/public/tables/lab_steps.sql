CREATE TABLE "public"."lab_steps" (
  "id"                   bigint                         NOT NULL DEFAULT nextval('public.lab_steps_id_seq'::regclass),
  "lab_id"               bigint                         NOT NULL,
  "title"                character varying(255)         NOT NULL,
  "instruction"          text                           NOT NULL,
  "expected_result_json" json,
  "reference_query"      text,
  "xp_reward"            smallint                       NOT NULL DEFAULT '0'::smallint,
  "sort_order"           smallint                       NOT NULL DEFAULT '1'::smallint,
  "created_at"           timestamp(0) without time zone,
  "updated_at"           timestamp(0) without time zone,
  CONSTRAINT "lab_steps_pkey" PRIMARY KEY (id),
  CONSTRAINT "lab_steps_lab_id_foreign" FOREIGN KEY (lab_id) REFERENCES public.labs(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."lab_steps_id_seq" OWNED BY "public"."lab_steps"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."lab_steps" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."lab_steps" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."lab_steps" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."lab_steps" TO "service_role";
