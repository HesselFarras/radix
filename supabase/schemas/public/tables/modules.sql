CREATE TABLE "public"."modules" (
  "id"                bigint                         NOT NULL DEFAULT nextval('public.modules_id_seq'::regclass),
  "course_id"         bigint                         NOT NULL,
  "title"             character varying(255)         NOT NULL,
  "slug"              character varying(255)         NOT NULL,
  "description"       text,
  "sort_order"        smallint                       NOT NULL,
  "estimated_minutes" smallint,
  "is_published"      boolean                        NOT NULL DEFAULT false,
  "created_at"        timestamp(0) without time zone,
  "updated_at"        timestamp(0) without time zone,
  CONSTRAINT "modules_course_id_foreign" FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE,
  CONSTRAINT "modules_course_id_slug_unique" UNIQUE (course_id, slug),
  CONSTRAINT "modules_course_id_sort_order_unique" UNIQUE (course_id, sort_order),
  CONSTRAINT "modules_pkey" PRIMARY KEY (id)
);

ALTER SEQUENCE "public"."modules_id_seq" OWNED BY "public"."modules"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."modules" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."modules" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."modules" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."modules" TO "service_role";
