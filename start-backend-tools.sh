#!/bin/bash
cd /app
export $(grep -v '^#' backend/.env | xargs)
npx ts-node -r tsconfig-paths/register --project tools-api/tsconfig.app.json tools-api/src/main.ts
