CREATE TABLE "public"."labs" (
  "id"           bigint                         NOT NULL DEFAULT nextval('public.labs_id_seq'::regclass),
  "module_id"    bigint                         NOT NULL,
  "title"        character varying(255)         NOT NULL,
  "description"  text,
  "mode"         character varying(255)         NOT NULL DEFAULT 'practice'::character varying,
  "schema_json"  json,
  "sort_order"   smallint                       NOT NULL DEFAULT '1'::smallint,
  "is_published" boolean                        NOT NULL DEFAULT false,
  "created_at"   timestamp(0) without time zone,
  "updated_at"   timestamp(0) without time zone,
  CONSTRAINT "labs_module_id_title_unique" UNIQUE (module_id, title),
  CONSTRAINT "labs_pkey" PRIMARY KEY (id),
  CONSTRAINT "labs_module_id_foreign" FOREIGN KEY (module_id) REFERENCES public.modules(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."labs_id_seq" OWNED BY "public"."labs"."id";

ALTER TABLE "public"."labs"
  ADD CONSTRAINT "labs_module_title_unique" UNIQUE (module_id, title);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."labs" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."labs" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."labs" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."labs" TO "service_role";
