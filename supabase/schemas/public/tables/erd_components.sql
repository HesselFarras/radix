CREATE TABLE "public"."erd_components" (
  "id"              bigint                         NOT NULL DEFAULT nextval('public.erd_components_id_seq'::regclass),
  "erd_puzzle_id"   bigint                         NOT NULL,
  "type"            character varying(255)         NOT NULL,
  "name"            character varying(255)         NOT NULL,
  "definition_json" json,
  "sort_order"      smallint                       NOT NULL DEFAULT '1'::smallint,
  "created_at"      timestamp(0) without time zone,
  "updated_at"      timestamp(0) without time zone,
  CONSTRAINT "erd_components_pkey" PRIMARY KEY (id),
  CONSTRAINT "erd_components_puzzle_name_unique" UNIQUE (erd_puzzle_id, name),
  CONSTRAINT "erd_components_erd_puzzle_id_foreign" FOREIGN KEY (erd_puzzle_id) REFERENCES public.erd_puzzles(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."erd_components_id_seq" OWNED BY "public"."erd_components"."id";

CREATE INDEX erd_components_puzzle_index ON public.erd_components USING btree (erd_puzzle_id);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_components" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."erd_components" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_components" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_components" TO "service_role";
