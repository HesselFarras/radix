CREATE TABLE "public"."enrollments" (
  "id"          bigint                         NOT NULL DEFAULT nextval('public.enrollments_id_seq'::regclass),
  "user_id"     bigint                         NOT NULL,
  "course_id"   bigint                         NOT NULL,
  "enrolled_at" timestamp(0) without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "created_at"  timestamp(0) without time zone,
  "updated_at"  timestamp(0) without time zone,
  CONSTRAINT "enrollments_course_id_foreign" FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE,
  CONSTRAINT "enrollments_pkey" PRIMARY KEY (id),
  CONSTRAINT "enrollments_user_id_course_id_unique" UNIQUE (user_id, course_id),
  CONSTRAINT "enrollments_user_id_foreign" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE
);

ALTER SEQUENCE "public"."enrollments_id_seq" OWNED BY "public"."enrollments"."id";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."enrollments" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."enrollments" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."enrollments" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."enrollments" TO "service_role";
