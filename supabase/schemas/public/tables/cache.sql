CREATE TABLE "public"."cache" (
  "key"        character varying(255) NOT NULL,
  "value"      text                   NOT NULL,
  "expiration" bigint                 NOT NULL,
  CONSTRAINT "cache_pkey" PRIMARY KEY (key)
);

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."cache" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."cache" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."cache" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."cache" TO "service_role";
