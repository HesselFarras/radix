CREATE TABLE "public"."user_badges" (
  "id"         bigint                         NOT NULL DEFAULT nextval('public.user_badges_id_seq'::regclass),
  "user_id"    bigint                         NOT NULL,
  "badge_id"   bigint                         NOT NULL,
  "awarded_at" timestamp(0) without time zone NOT NULL,
  "created_at" timestamp(0) without time zone,
  "updated_at" timestamp(0) without time zone,
  CONSTRAINT "user_badges_badge_id_foreign" FOREIGN KEY (badge_id) REFERENCES public.badges(id) ON DELETE CASCADE,
  CONSTRAINT "user_badges_pkey" PRIMARY KEY (id),
  CONSTRAINT "user_badges_user_id_badge_id_unique" UNIQUE (user_id, badge_id),
  CONSTRAINT "user_badges_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."user_badges_id_seq" OWNED BY "public"."user_badges"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."user_badges" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."user_badges" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."user_badges" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."user_badges" TO "service_role";
