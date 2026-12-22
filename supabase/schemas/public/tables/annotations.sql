CREATE TABLE "public"."annotations" (
  "id"            bigint                         NOT NULL DEFAULT nextval('public.annotations_id_seq'::regclass),
  "user_id"       bigint                         NOT NULL,
  "topic_id"      bigint                         NOT NULL,
  "type"          character varying(255)         NOT NULL,
  "selected_text" text,
  "note"          text,
  "position_json" json,
  "created_at"    timestamp(0) without time zone,
  "updated_at"    timestamp(0) without time zone,
  CONSTRAINT "annotations_pkey" PRIMARY KEY (id),
  CONSTRAINT "annotations_topic_id_foreign" FOREIGN KEY (topic_id) REFERENCES public.topics(id) ON DELETE CASCADE,
  CONSTRAINT "annotations_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."annotations_id_seq" OWNED BY "public"."annotations"."id";

CREATE INDEX annotations_user_id_topic_id_index ON public.annotations USING btree (user_id, topic_id);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."annotations" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."annotations" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."annotations" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."annotations" TO "service_role";
