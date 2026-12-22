CREATE TABLE "public"."user_settings" (
  "id"         bigint                         NOT NULL DEFAULT nextval('public.user_settings_id_seq'::regclass),
  "user_id"    bigint                         NOT NULL,
  "font_scale" smallint                       NOT NULL DEFAULT '100'::smallint,
  "locale"     character varying(10)          NOT NULL DEFAULT 'id'::character varying,
  "theme"      character varying(20)          NOT NULL DEFAULT 'light'::character varying,
  "created_at" timestamp(0) without time zone,
  "updated_at" timestamp(0) without time zone,
  CONSTRAINT "user_settings_pkey" PRIMARY KEY (id),
  CONSTRAINT "user_settings_user_id_unique" UNIQUE (user_id),
  CONSTRAINT "user_settings_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."user_settings_id_seq" OWNED BY "public"."user_settings"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."user_settings" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."user_settings" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."user_settings" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."user_settings" TO "service_role";
