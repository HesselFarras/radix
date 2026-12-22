CREATE TABLE "public"."badges" (
  "id"             bigint                         NOT NULL DEFAULT nextval('public.badges_id_seq'::regclass),
  "name"           character varying(255)         NOT NULL,
  "description"    text                           NOT NULL,
  "criteria_type"  character varying(255)         NOT NULL,
  "criteria_value" integer,
  "icon"           character varying(255),
  "is_active"      boolean                        NOT NULL DEFAULT true,
  "created_at"     timestamp(0) without time zone,
  "updated_at"     timestamp(0) without time zone,
  CONSTRAINT "badges_pkey" PRIMARY KEY (id)
);

ALTER SEQUENCE "public"."badges_id_seq" OWNED BY "public"."badges"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."badges" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."badges" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."badges" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."badges" TO "service_role";
