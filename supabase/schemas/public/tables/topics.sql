CREATE TABLE "public"."topics" (
  "id"                bigint                         NOT NULL DEFAULT nextval('public.topics_id_seq'::regclass),
  "module_id"         bigint                         NOT NULL,
  "title"             character varying(255)         NOT NULL,
  "slug"              character varying(255)         NOT NULL,
  "content_json"      json                           NOT NULL,
  "sort_order"        smallint                       NOT NULL,
  "estimated_minutes" smallint,
  "is_published"      boolean                        NOT NULL DEFAULT false,
  "created_at"        timestamp(0) without time zone,
  "updated_at"        timestamp(0) without time zone,
  CONSTRAINT "topics_module_id_foreign" FOREIGN KEY (module_id) REFERENCES public.modules(id) ON DELETE CASCADE,
  CONSTRAINT "topics_module_id_slug_unique" UNIQUE (module_id, slug),
  CONSTRAINT "topics_module_id_sort_order_unique" UNIQUE (module_id, sort_order),
  CONSTRAINT "topics_pkey" PRIMARY KEY (id)
);

ALTER SEQUENCE "public"."topics_id_seq" OWNED BY "public"."topics"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."topics" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."topics" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."topics" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."topics" TO "service_role";
