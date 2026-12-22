CREATE TABLE "public"."courses" (
  "id"           bigint                         NOT NULL DEFAULT nextval('public.courses_id_seq'::regclass),
  "title"        character varying(255)         NOT NULL,
  "slug"         character varying(255)         NOT NULL,
  "description"  text,
  "is_published" boolean                        NOT NULL DEFAULT false,
  "created_at"   timestamp(0) without time zone,
  "updated_at"   timestamp(0) without time zone,
  CONSTRAINT "courses_pkey" PRIMARY KEY (id),
  CONSTRAINT "courses_slug_unique" UNIQUE (slug)
);

ALTER SEQUENCE "public"."courses_id_seq" OWNED BY "public"."courses"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."courses" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."courses" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."courses" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."courses" TO "service_role";
