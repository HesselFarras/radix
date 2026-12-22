CREATE TABLE "public"."cache_locks" (
  "key"        character varying(255) NOT NULL,
  "owner"      character varying(255) NOT NULL,
  "expiration" bigint                 NOT NULL,
  CONSTRAINT "cache_locks_pkey" PRIMARY KEY (key)
);

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."cache_locks" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."cache_locks" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."cache_locks" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."cache_locks" TO "service_role";
