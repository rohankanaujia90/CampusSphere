BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "collaboration_application" (
    "id" bigserial PRIMARY KEY,
    "vacancyId" bigint NOT NULL,
    "applicantId" bigint NOT NULL,
    "message" text NOT NULL,
    "portfolioUrl" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "decidedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "collaboration_application_unique_idx" ON "collaboration_application" USING btree ("vacancyId", "applicantId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "opportunity" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "organizer" text NOT NULL,
    "type" text NOT NULL,
    "domains" json NOT NULL,
    "description" text NOT NULL,
    "eligibility" text NOT NULL,
    "officialUrl" text,
    "registrationDeadline" timestamp without time zone,
    "submissionDeadline" timestamp without time zone,
    "mode" text NOT NULL,
    "teamSizeMin" bigint NOT NULL DEFAULT 1,
    "teamSizeMax" bigint NOT NULL DEFAULT 1,
    "requiredSkills" json NOT NULL,
    "deliverables" json NOT NULL,
    "isSample" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "preparation_task" (
    "id" bigserial PRIMARY KEY,
    "savedOpportunityId" bigint NOT NULL,
    "kind" text NOT NULL,
    "title" text NOT NULL,
    "sortOrder" bigint NOT NULL,
    "dueDate" timestamp without time zone NOT NULL,
    "completed" boolean NOT NULL DEFAULT false,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "preparation_task_saved_idx" ON "preparation_task" USING btree ("savedOpportunityId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "project" (
    "id" bigserial PRIMARY KEY,
    "ownerId" bigint NOT NULL,
    "title" text NOT NULL,
    "tagline" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "techStack" json NOT NULL,
    "requiredSkills" json NOT NULL,
    "stage" text NOT NULL,
    "teamSize" bigint NOT NULL DEFAULT 1,
    "weeklyCommitmentHours" bigint NOT NULL DEFAULT 5,
    "contributionTypes" json NOT NULL,
    "repoUrl" text,
    "demoUrl" text,
    "coverStyle" bigint NOT NULL DEFAULT 0,
    "likeCount" bigint NOT NULL DEFAULT 0,
    "commentCount" bigint NOT NULL DEFAULT 0,
    "isSample" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "project_owner_idx" ON "project" USING btree ("ownerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "project_bookmark" (
    "id" bigserial PRIMARY KEY,
    "projectId" bigint NOT NULL,
    "profileId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "project_bookmark_unique_idx" ON "project_bookmark" USING btree ("projectId", "profileId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "project_comment" (
    "id" bigserial PRIMARY KEY,
    "projectId" bigint NOT NULL,
    "profileId" bigint NOT NULL,
    "authorName" text NOT NULL,
    "text" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "project_comment_project_idx" ON "project_comment" USING btree ("projectId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "project_contribution" (
    "id" bigserial PRIMARY KEY,
    "projectId" bigint NOT NULL,
    "profileId" bigint NOT NULL,
    "role" text NOT NULL,
    "skills" json NOT NULL,
    "summary" text,
    "summaryConfirmed" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "project_contribution_profile_idx" ON "project_contribution" USING btree ("profileId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "project_like" (
    "id" bigserial PRIMARY KEY,
    "projectId" bigint NOT NULL,
    "profileId" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "project_like_unique_idx" ON "project_like" USING btree ("projectId", "profileId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "project_vacancy" (
    "id" bigserial PRIMARY KEY,
    "projectId" bigint NOT NULL,
    "role" text NOT NULL,
    "responsibilities" text NOT NULL,
    "requiredSkills" json NOT NULL,
    "niceToHaveSkills" json NOT NULL,
    "hoursPerWeek" bigint NOT NULL DEFAULT 5,
    "durationWeeks" bigint NOT NULL DEFAULT 8,
    "openToLearners" boolean NOT NULL DEFAULT true,
    "status" text NOT NULL DEFAULT 'open'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "project_vacancy_project_idx" ON "project_vacancy" USING btree ("projectId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "roadmap_task" (
    "id" bigserial PRIMARY KEY,
    "profileId" bigint NOT NULL,
    "trackKey" text NOT NULL,
    "categoryKey" text NOT NULL,
    "criterionKey" text NOT NULL,
    "title" text NOT NULL,
    "detail" text NOT NULL,
    "dayIndex" bigint NOT NULL,
    "estimatedMinutes" bigint NOT NULL,
    "kind" text NOT NULL DEFAULT 'learn'::text,
    "completed" boolean NOT NULL DEFAULT false,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "roadmap_task_profile_idx" ON "roadmap_task" USING btree ("profileId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "saved_opportunity" (
    "id" bigserial PRIMARY KEY,
    "profileId" bigint NOT NULL,
    "opportunityId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'saved'::text,
    "savedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "saved_opportunity_unique_idx" ON "saved_opportunity" USING btree ("profileId", "opportunityId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "student_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid,
    "fullName" text NOT NULL,
    "college" text NOT NULL,
    "department" text NOT NULL,
    "year" bigint NOT NULL,
    "bio" text NOT NULL DEFAULT ''::text,
    "skills" json NOT NULL,
    "interests" json NOT NULL,
    "careerGoal" text,
    "weeklyHours" bigint NOT NULL DEFAULT 6,
    "githubUrl" text,
    "leetcodeUrl" text,
    "codechefUrl" text,
    "linkedinUrl" text,
    "linksConsent" boolean NOT NULL DEFAULT false,
    "isSample" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "student_profile_auth_user_idx" ON "student_profile" USING btree ("authUserId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "collaboration_application"
    ADD CONSTRAINT "collaboration_application_fk_0"
    FOREIGN KEY("vacancyId")
    REFERENCES "project_vacancy"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "collaboration_application"
    ADD CONSTRAINT "collaboration_application_fk_1"
    FOREIGN KEY("applicantId")
    REFERENCES "student_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "preparation_task"
    ADD CONSTRAINT "preparation_task_fk_0"
    FOREIGN KEY("savedOpportunityId")
    REFERENCES "saved_opportunity"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "project"
    ADD CONSTRAINT "project_fk_0"
    FOREIGN KEY("ownerId")
    REFERENCES "student_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "project_bookmark"
    ADD CONSTRAINT "project_bookmark_fk_0"
    FOREIGN KEY("projectId")
    REFERENCES "project"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "project_bookmark"
    ADD CONSTRAINT "project_bookmark_fk_1"
    FOREIGN KEY("profileId")
    REFERENCES "student_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "project_comment"
    ADD CONSTRAINT "project_comment_fk_0"
    FOREIGN KEY("projectId")
    REFERENCES "project"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "project_comment"
    ADD CONSTRAINT "project_comment_fk_1"
    FOREIGN KEY("profileId")
    REFERENCES "student_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "project_contribution"
    ADD CONSTRAINT "project_contribution_fk_0"
    FOREIGN KEY("projectId")
    REFERENCES "project"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "project_contribution"
    ADD CONSTRAINT "project_contribution_fk_1"
    FOREIGN KEY("profileId")
    REFERENCES "student_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "project_like"
    ADD CONSTRAINT "project_like_fk_0"
    FOREIGN KEY("projectId")
    REFERENCES "project"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "project_like"
    ADD CONSTRAINT "project_like_fk_1"
    FOREIGN KEY("profileId")
    REFERENCES "student_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "project_vacancy"
    ADD CONSTRAINT "project_vacancy_fk_0"
    FOREIGN KEY("projectId")
    REFERENCES "project"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "roadmap_task"
    ADD CONSTRAINT "roadmap_task_fk_0"
    FOREIGN KEY("profileId")
    REFERENCES "student_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "saved_opportunity"
    ADD CONSTRAINT "saved_opportunity_fk_0"
    FOREIGN KEY("profileId")
    REFERENCES "student_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "saved_opportunity"
    ADD CONSTRAINT "saved_opportunity_fk_1"
    FOREIGN KEY("opportunityId")
    REFERENCES "opportunity"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "student_profile"
    ADD CONSTRAINT "student_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR campussphere
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('campussphere', '20261026085331203', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261026085331203', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260924105404509', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105404509', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260924105232991', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105232991', "timestamp" = now();


COMMIT;
