CREATE TABLE "public"."erd_attempts" (
  "id"             bigint                         NOT NULL DEFAULT nextval('public.erd_attempts_id_seq'::regclass),
  "user_id"        bigint                         NOT NULL,
  "erd_puzzle_id"  bigint                         NOT NULL,
  "answer_json"    json                           NOT NULL,
  "score"          smallint                       NOT NULL DEFAULT '0'::smallint,
  "passed"         boolean                        NOT NULL DEFAULT false,
  "xp_earned"      smallint                       NOT NULL DEFAULT '0'::smallint,
  "attempt_number" smallint                       NOT NULL DEFAULT '1'::smallint,
  "completed_at"   timestamp(0) without time zone,
  "created_at"     timestamp(0) without time zone,
  "updated_at"     timestamp(0) without time zone,
  CONSTRAINT "erd_attempts_pkey" PRIMARY KEY (id),
  CONSTRAINT "erd_attempts_erd_puzzle_id_foreign" FOREIGN KEY (erd_puzzle_id) REFERENCES public.erd_puzzles(id) ON DELETE CASCADE,
  CONSTRAINT "erd_attempts_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."erd_attempts_id_seq" OWNED BY "public"."erd_attempts"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_attempts" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."erd_attempts" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_attempts" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_attempts" TO "service_role";
