CREATE TABLE "public"."erd_puzzles" (
  "id"           bigint                         NOT NULL DEFAULT nextval('public.erd_puzzles_id_seq'::regclass),
  "module_id"    bigint                         NOT NULL,
  "title"        character varying(255)         NOT NULL,
  "case_text"    text                           NOT NULL,
  "instructions" text,
  "max_score"    smallint                       NOT NULL DEFAULT '100'::smallint,
  "xp_reward"    smallint                       NOT NULL DEFAULT '25'::smallint,
  "is_published" boolean                        NOT NULL DEFAULT false,
  "created_at"   timestamp(0) without time zone,
  "updated_at"   timestamp(0) without time zone,
  CONSTRAINT "erd_puzzles_module_id_title_unique" UNIQUE (module_id, title),
  CONSTRAINT "erd_puzzles_pkey" PRIMARY KEY (id),
  CONSTRAINT "erd_puzzles_module_id_foreign" FOREIGN KEY (module_id) REFERENCES public.modules(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."erd_puzzles_id_seq" OWNED BY "public"."erd_puzzles"."id";

ALTER TABLE "public"."erd_puzzles"
  ADD CONSTRAINT "erd_puzzles_module_title_unique" UNIQUE (module_id, title);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_puzzles" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."erd_puzzles" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_puzzles" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_puzzles" TO "service_role";
