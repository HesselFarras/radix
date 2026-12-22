CREATE TABLE "public"."xp_transactions" (
  "id"              bigint                         NOT NULL DEFAULT nextval('public.xp_transactions_id_seq'::regclass),
  "user_id"         bigint                         NOT NULL,
  "source_type"     character varying(255)         NOT NULL,
  "source_id"       bigint,
  "amount"          integer                        NOT NULL,
  "idempotency_key" character varying(255)         NOT NULL,
  "description"     character varying(255)         NOT NULL,
  "created_at"      timestamp(0) without time zone,
  "updated_at"      timestamp(0) without time zone,
  CONSTRAINT "xp_transactions_idempotency_key_unique" UNIQUE (idempotency_key),
  CONSTRAINT "xp_transactions_pkey" PRIMARY KEY (id),
  CONSTRAINT "xp_transactions_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."xp_transactions_id_seq" OWNED BY "public"."xp_transactions"."id";

CREATE INDEX xp_transactions_source_type_source_id_index ON public.xp_transactions USING btree (source_type, source_id);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."xp_transactions" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."xp_transactions" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."xp_transactions" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."xp_transactions" TO "service_role";
