CREATE TABLE "public"."password_reset_tokens" (
  "email"      character varying(255)         NOT NULL,
  "token"      character varying(255)         NOT NULL,
  "created_at" timestamp(0) without time zone,
  CONSTRAINT "password_reset_tokens_pkey" PRIMARY KEY (email)
);

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."password_reset_tokens" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."password_reset_tokens" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."password_reset_tokens" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."password_reset_tokens" TO "service_role";
