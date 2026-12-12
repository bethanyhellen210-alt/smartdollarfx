-- Bring the original baseline migration up to the current Prisma schema.
-- This migration is additive: it does not drop or rewrite existing user data.

ALTER TABLE "User"
  ADD COLUMN "mpesaBalance" DOUBLE PRECISION NOT NULL DEFAULT 0,
  ADD COLUMN "role" TEXT NOT NULL DEFAULT 'user',
  ADD COLUMN "suspended" BOOLEAN NOT NULL DEFAULT false,
  ADD COLUMN "autoApprove" BOOLEAN NOT NULL DEFAULT false,
  ADD COLUMN "winRate" DOUBLE PRECISION;

CREATE TABLE "UserMessage" (
  "id" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "title" TEXT NOT NULL DEFAULT 'MPESA',
  "body" TEXT NOT NULL,
  "read" BOOLEAN NOT NULL DEFAULT false,
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "UserMessage_pkey" PRIMARY KEY ("id")
);

CREATE TABLE "DeviceToken" (
  "token" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "DeviceToken_pkey" PRIMARY KEY ("token")
);

CREATE TABLE "PaymentMethod" (
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "label" TEXT NOT NULL,
  "enabled" BOOLEAN NOT NULL DEFAULT true,
  "config" TEXT DEFAULT '{}',
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updatedAt" TIMESTAMP(3) NOT NULL,
  CONSTRAINT "PaymentMethod_pkey" PRIMARY KEY ("id")
);

CREATE TABLE "SiteSetting" (
  "id" TEXT NOT NULL,
  "key" TEXT NOT NULL,
  "value" TEXT NOT NULL,
  CONSTRAINT "SiteSetting_pkey" PRIMARY KEY ("id")
);

CREATE INDEX "UserMessage_userId_createdAt_idx" ON "UserMessage"("userId", "createdAt");
CREATE INDEX "DeviceToken_userId_idx" ON "DeviceToken"("userId");
CREATE UNIQUE INDEX "PaymentMethod_name_key" ON "PaymentMethod"("name");
CREATE UNIQUE INDEX "SiteSetting_key_key" ON "SiteSetting"("key");
