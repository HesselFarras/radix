CREATE TABLE "public"."migrations" (
  "id"        integer                NOT NULL DEFAULT nextval('public.migrations_id_seq'::regclass),
  "migration" character varying(255) NOT NULL,
  "batch"     integer                NOT NULL,
  CONSTRAINT "migrations_pkey" PRIMARY KEY (id)
);

ALTER SEQUENCE "public"."migrations_id_seq" OWNED BY "public"."migrations"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."migrations" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."migrations" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."migrations" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."migrations" TO "service_role";
