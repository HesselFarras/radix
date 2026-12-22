CREATE TABLE "public"."admin_action_logs" (
  "id"             bigint                         NOT NULL DEFAULT nextval('public.admin_action_logs_id_seq'::regclass),
  "admin_id"       bigint                         NOT NULL,
  "target_user_id" bigint                         NOT NULL,
  "action"         character varying(255)         NOT NULL,
  "reason"         text                           NOT NULL,
  "metadata_json"  json,
  "created_at"     timestamp(0) without time zone,
  "updated_at"     timestamp(0) without time zone,
  CONSTRAINT "admin_action_logs_pkey" PRIMARY KEY (id),
  CONSTRAINT "admin_action_logs_admin_id_foreign" FOREIGN KEY (admin_id) REFERENCES public.users(id) ON DELETE CASCADE,
  CONSTRAINT "admin_action_logs_target_user_id_foreign" FOREIGN KEY (target_user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."admin_action_logs_id_seq" OWNED BY "public"."admin_action_logs"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."admin_action_logs" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."admin_action_logs" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."admin_action_logs" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."admin_action_logs" TO "service_role";
