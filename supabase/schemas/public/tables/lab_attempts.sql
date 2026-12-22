CREATE TABLE "public"."lab_attempts" (
  "id"           bigint                         NOT NULL DEFAULT nextval('public.lab_attempts_id_seq'::regclass),
  "user_id"      bigint                         NOT NULL,
  "lab_step_id"  bigint                         NOT NULL,
  "query_text"   text                           NOT NULL,
  "result_json"  json,
  "is_correct"   boolean                        NOT NULL DEFAULT false,
  "xp_earned"    smallint                       NOT NULL DEFAULT '0'::smallint,
  "attempted_at" timestamp(0) without time zone NOT NULL,
  "created_at"   timestamp(0) without time zone,
  "updated_at"   timestamp(0) without time zone,
  CONSTRAINT "lab_attempts_pkey" PRIMARY KEY (id),
  CONSTRAINT "lab_attempts_lab_step_id_foreign" FOREIGN KEY (lab_step_id) REFERENCES public.lab_steps(id) ON DELETE CASCADE,
  CONSTRAINT "lab_attempts_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."lab_attempts_id_seq" OWNED BY "public"."lab_attempts"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."lab_attempts" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."lab_attempts" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."lab_attempts" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."lab_attempts" TO "service_role";
