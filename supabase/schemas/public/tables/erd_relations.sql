CREATE TABLE "public"."erd_relations" (
  "id"              bigint                         NOT NULL DEFAULT nextval('public.erd_relations_id_seq'::regclass),
  "erd_puzzle_id"   bigint                         NOT NULL,
  "name"            character varying(255)         NOT NULL,
  "definition_json" json,
  "created_at"      timestamp(0) without time zone,
  "updated_at"      timestamp(0) without time zone,
  CONSTRAINT "erd_relations_erd_puzzle_id_foreign" FOREIGN KEY (erd_puzzle_id) REFERENCES public.erd_puzzles(id) ON DELETE CASCADE,
  CONSTRAINT "erd_relations_pkey" PRIMARY KEY (id),
  CONSTRAINT "erd_relations_puzzle_name_unique" UNIQUE (erd_puzzle_id, name)
);

ALTER SEQUENCE "public"."erd_relations_id_seq" OWNED BY "public"."erd_relations"."id";

CREATE INDEX erd_relations_puzzle_index ON public.erd_relations USING btree (erd_puzzle_id);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_relations" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."erd_relations" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_relations" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."erd_relations" TO "service_role";
