#!/bin/bash
cd /app
export $(grep -v '^#' backend/.env | xargs)
npx ts-node -r tsconfig-paths/register --project backend-chat/tsconfig.app.json backend-chat/src/main.ts
