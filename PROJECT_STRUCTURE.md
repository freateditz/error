# Project Structure Documentation

## Overview
This is a restructured NX monorepo chat application with blockchain integration (Aptos). The project has been reorganized to work with standard deployment infrastructure while maintaining all original functionality.

## Directory Structure

```
/app/
├── backend/                    # Backend services (NEW STRUCTURE)
│   ├── src/
│   │   ├── chat-api/          # Chat API service (from backend-chat)
│   │   ├── tools-api/         # Tools API service (from tools-api)
│   │   └── lib/               # Shared libraries
│   │       ├── nest-modules/  # NestJS modules (auth, config, storage)
│   │       ├── aptos/         # Aptos blockchain integration
│   │       └── helpers/       # Utility helpers
│   ├── package.json
│   ├── tsconfig.json
│   └── .env
│
├── frontend/                   # Frontend application (from frontend-chat)
│   ├── app/                   # Next.js app directory
│   │   ├── admin/            # Admin pages
│   │   ├── chat/             # Chat pages
│   │   ├── dashboard/        # Dashboard pages
│   │   ├── collector/        # Collector pages
│   │   └── reviewer/         # Reviewer pages
│   ├── src/
│   │   ├── components/       # React components
│   │   ├── context/          # React context providers
│   │   ├── hooks/            # Custom React hooks
│   │   └── lib/              # Utilities
│   ├── public/               # Static assets
│   ├── package.json
│   ├── next.config.js
│   ├── tailwind.config.js
│   └── .env
│
├── shared/                    # Shared resources
│   └── contracts/            # Blockchain contracts
│
├── backend-chat/             # Original backend-chat (LEGACY)
├── frontend-chat/            # Original frontend-chat (LEGACY)
├── tools-api/                # Original tools-api (LEGACY)
├── lib/                      # Original lib (LEGACY)
│
├── package.json              # Root package.json (NX monorepo)
├── nx.json                   # NX configuration
├── tsconfig.base.json        # Base TypeScript config
├── start.sh                  # Startup script
└── README.md

```

## Services

### 1. Backend Chat API (Port 8001)
- **Technology**: NestJS (Node.js/TypeScript)
- **Purpose**: Main chat API with AI integration
- **Endpoints**: `/chat-api/*`
- **Documentation**: `http://localhost:8001/chat/v1/docs`

### 2. Backend Tools API (Port 8002)
- **Technology**: NestJS (Node.js/TypeScript)
- **Purpose**: Additional tools and utilities API
- **Endpoints**: `/tools/*`
- **Documentation**: `http://localhost:8002/tools/v1/docs`

### 3. Frontend (Port 3000)
- **Technology**: Next.js (React)
- **Purpose**: User interface
- **URL**: `http://localhost:3000`

## Tech Stack

### Backend
- **Framework**: NestJS
- **Language**: TypeScript
- **Database**: MongoDB
- **Cache**: Redis (via ioredis)
- **AI/ML**: 
  - OpenAI
  - Anthropic (Claude)
  - Langchain
  - Perplexity AI
- **Blockchain**: Aptos (via @aptos-labs/ts-sdk, move-agent-kit)
- **Storage**: Google Cloud Storage
- **Other**: ElevenLabs (audio), Ideogram (images)

### Frontend
- **Framework**: Next.js 14
- **UI Library**: React 18
- **Styling**: Tailwind CSS
- **UI Components**: Radix UI
- **State Management**: React Context + Tanstack Query
- **Wallet Adapters**: Aptos wallet integration
- **Markdown**: react-markdown with syntax highlighting

## Environment Variables

### Backend (.env)
Required environment variables are documented in `/app/backend/.env`

Key variables:
- `NODE_ENV`: development/production
- `PORT_CHAT`: Chat API port (8001)
- `PORT_TOOLS`: Tools API port (8002)
- `MONGO_URI`: MongoDB connection string
- `REDIS_*`: Redis configuration
- `JWT_SECRET_KEY`: JWT secret
- `OPENAI_API_KEY`: OpenAI API key
- Plus many other API keys for various services

### Frontend (.env)
- `NEXT_PUBLIC_BACKEND_URL`: Backend Chat API URL
- `NEXT_PUBLIC_TOOLS_API_URL`: Tools API URL

## Running the Application

### Quick Start
```bash
./start.sh
```

### Manual Start

1. **Install Dependencies**
   ```bash
   # Root dependencies
   cd /app && npm install --legacy-peer-deps
   
   # Frontend dependencies
   cd /app/frontend && npm install
   ```

2. **Start MongoDB and Redis**
   ```bash
   sudo service mongodb start
   sudo service redis-server start
   ```

3. **Start Services with Supervisor**
   ```bash
   sudo supervisorctl reread
   sudo supervisorctl update
   sudo supervisorctl start app:*
   ```

### Development Commands

#### Using NX (from root)
```bash
# Frontend
npm run fn-chat:dev

# Backend Chat
npm run bn-chat:dev

# Tools API
npm run tools-api:dev

# All services
npm run dev
```

#### Individual Services
```bash
# Backend Chat
cd /app && npx ts-node backend-chat/src/main.ts

# Tools API
cd /app && npx ts-node tools-api/src/main.ts

# Frontend
cd /app/frontend && npm run dev
```

## Supervisor Management

### View Status
```bash
sudo supervisorctl status
```

### Restart Services
```bash
# Restart all
sudo supervisorctl restart app:*

# Restart individual
sudo supervisorctl restart backend-chat
sudo supervisorctl restart backend-tools
sudo supervisorctl restart frontend
```

### View Logs
```bash
# Backend Chat
tail -f /var/log/supervisor/backend-chat.log
tail -f /var/log/supervisor/backend-chat.err.log

# Backend Tools
tail -f /var/log/supervisor/backend-tools.log
tail -f /var/log/supervisor/backend-tools.err.log

# Frontend
tail -f /var/log/supervisor/frontend.log
tail -f /var/log/supervisor/frontend.err.log
```

## API Documentation

Once running, visit:
- Chat API: http://localhost:8001/chat/v1/docs
- Tools API: http://localhost:8002/tools/v1/docs

## Shared Libraries

### @nest-modules
Located at `/app/backend/src/lib/nest-modules/src/`
- **auth**: JWT authentication module
- **config**: Configuration service
- **admin-config**: Admin configuration
- **storage**: Google Cloud Storage integration
- **bucket**: Bucket management

### @aptos
Located at `/app/backend/src/lib/aptos/src/`
- Aptos blockchain integration utilities

### @helpers
Located at `/app/backend/src/lib/helpers/src/`
- General utility functions

## Key Features

1. **Chat Application**: AI-powered chat with multiple AI providers
2. **Blockchain Integration**: Aptos blockchain wallet support
3. **Admin Panel**: Configuration and management
4. **Collector System**: NFT and token collection management
5. **Reviewer System**: Content review workflow
6. **Multi-wallet Support**: Various Aptos wallets
7. **Media Generation**: Image and audio generation
8. **Social Integration**: Twitter embed, Lens, Farcaster

## Migration Notes

### From Original Structure
- `backend-chat/src/*` → `backend/src/chat-api/*`
- `tools-api/src/*` → `backend/src/tools-api/*`
- `frontend-chat/*` → `frontend/*`
- `lib/*` → `backend/src/lib/*`

### Import Path Updates
TypeScript path aliases are configured in `tsconfig.json`:
- `@nest-modules` → `./backend/src/lib/nest-modules/src/index.ts`
- `@aptos` → `./backend/src/lib/aptos/src/index.ts`
- `@helpers` → `./backend/src/lib/helpers/src/index.ts`

## Troubleshooting

### Services Not Starting
1. Check MongoDB is running: `sudo service mongodb status`
2. Check Redis is running: `sudo service redis-server status`
3. Verify .env files exist and have required variables
4. Check logs: `tail -f /var/log/supervisor/*.log`

### Port Conflicts
- Chat API: 8001
- Tools API: 8002
- Frontend: 3000
- MongoDB: 27017
- Redis: 6379

### Dependencies Issues
Use `--legacy-peer-deps` flag:
```bash
npm install --legacy-peer-deps
```

## Next Steps

1. **Configure Environment Variables**: Update `/app/backend/.env` with your API keys
2. **Start Services**: Run `./start.sh`
3. **Test APIs**: Visit the Swagger documentation endpoints
4. **Access Frontend**: Open http://localhost:3000

## Security Notes

⚠️ **IMPORTANT**: 
- Change `JWT_SECRET_KEY` in production
- Never commit `.env` files to version control
- Keep all API keys secure
- Use proper authentication in production
