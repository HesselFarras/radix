CREATE TABLE "public"."users" (
  "id"                      bigint                         NOT NULL DEFAULT nextval('public.users_id_seq'::regclass),
  "name"                    character varying(255)         NOT NULL,
  "email"                   character varying(255)         NOT NULL,
  "email_verified_at"       timestamp(0) without time zone,
  "password"                character varying(255)         NOT NULL,
  "remember_token"          character varying(100),
  "created_at"              timestamp(0) without time zone,
  "updated_at"              timestamp(0) without time zone,
  "nim"                     character varying(255),
  "role"                    character varying(255)         NOT NULL DEFAULT 'student'::character varying,
  "total_xp"                integer                        NOT NULL DEFAULT 0,
  "streak_days"             smallint                       NOT NULL DEFAULT '0'::smallint,
  "is_active"               boolean                        NOT NULL DEFAULT true,
  "is_leaderboard_visible"  boolean                        NOT NULL DEFAULT true,
  "onboarding_completed_at" timestamp(0) without time zone,
  CONSTRAINT "users_email_unique" UNIQUE (email),
  CONSTRAINT "users_nim_unique" UNIQUE (nim),
  CONSTRAINT "users_pkey" PRIMARY KEY (id)
);

ALTER SEQUENCE "public"."users_id_seq" OWNED BY "public"."users"."id";

CREATE INDEX users_role_index ON public.users USING btree (ROLE);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."users" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."users" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."users" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."users" TO "service_role";
