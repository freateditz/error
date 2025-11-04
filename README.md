# Chat Application with Blockchain Integration

A full-stack chat application built with NestJS, Next.js, and Aptos blockchain integration. Features AI-powered chat, multi-wallet support, and comprehensive admin tools.

## 🚀 Quick Start

```bash
# One-command startup
./start.sh
```

Then visit:
- **Frontend**: http://localhost:3000
- **Chat API**: http://localhost:8001/chat-api
- **Tools API**: http://localhost:8002/tools
- **API Docs**: http://localhost:8001/chat/v1/docs

## 📁 Project Structure

```
/app/
├── backend/                # Backend services
│   └── src/
│       ├── chat-api/      # Chat API service (NestJS)
│       ├── tools-api/     # Tools API service (NestJS)
│       └── lib/           # Shared libraries
├── frontend/              # Frontend application (Next.js)
│   ├── app/              # Next.js pages
│   └── src/              # React components
└── shared/               # Shared resources
```

See [PROJECT_STRUCTURE.md](./PROJECT_STRUCTURE.md) for detailed documentation.

## 🛠️ Tech Stack

**Backend:**
- NestJS (TypeScript)
- MongoDB
- Redis
- OpenAI, Anthropic, Langchain
- Aptos Blockchain

**Frontend:**
- Next.js 14
- React 18
- Tailwind CSS
- Radix UI

## 📋 Prerequisites

- Node.js 20+
- MongoDB
- Redis
- npm or yarn

## 🔧 Installation

### 1. Install Dependencies
```bash
# Root dependencies (NX monorepo)
npm install --legacy-peer-deps

# Frontend dependencies
cd frontend && npm install
```

### 2. Configure Environment

**Backend** (`/app/backend/.env`):
```env
NODE_ENV=development
PORT_CHAT=8001
PORT_TOOLS=8002
MONGO_URI=mongodb://localhost:27017/chat-app
REDIS_PWD=password
REDIS_HOST=localhost
REDIS_PORT=6379
JWT_SECRET_KEY=your-secret-key
OPENAI_API_KEY=your-openai-key
# ... (see backend/.env for full list)
```

**Frontend** (`/app/frontend/.env`):
```env
NEXT_PUBLIC_BACKEND_URL=http://localhost:8001
NEXT_PUBLIC_TOOLS_API_URL=http://localhost:8002
```

### 3. Start Services

**Option A: Using startup script**
```bash
./start.sh
```

**Option B: Using supervisor**
```bash
sudo supervisorctl start app:*
```

**Option C: Manual (development)**
```bash
# Terminal 1 - Backend Chat
npm run bn-chat:dev

# Terminal 2 - Tools API
npm run tools-api:dev

# Terminal 3 - Frontend
npm run fn-chat:dev
```

## 🔍 Available Commands

```bash
# Development
npm run fn-chat:dev          # Start frontend dev server
npm run bn-chat:dev          # Start backend chat dev server
npm run tools-api:dev        # Start tools API dev server
npm run dev                  # Start all services

# Build
npm run fn-chat:build        # Build frontend
npm run bn-chat:build        # Build backend chat
npm run tools-api:build      # Build tools API
npm run build                # Build all

# Production
npm run fn-chat:prod         # Start frontend production
npm run bn-chat:prod         # Start backend chat production
npm run tools-api:prod       # Start tools API production
```

## 📊 Monitoring

### View Service Status
```bash
sudo supervisorctl status
```

### View Logs
```bash
# Backend Chat
tail -f /var/log/supervisor/backend-chat.log

# Tools API
tail -f /var/log/supervisor/backend-tools.log

# Frontend
tail -f /var/log/supervisor/frontend.log
```

### Restart Services
```bash
sudo supervisorctl restart app:*
```

## 🎯 Key Features

- 💬 **AI-Powered Chat**: Integration with OpenAI, Anthropic, and more
- 🔗 **Blockchain Integration**: Aptos wallet support
- 👨‍💼 **Admin Panel**: Comprehensive management tools
- 🎨 **Media Generation**: AI image and audio generation
- 📱 **Responsive UI**: Mobile-friendly design
- 🔐 **Authentication**: JWT-based auth system
- 📊 **Dashboard**: Analytics and monitoring
- 🌐 **Social Integration**: Twitter, Lens, Farcaster

## 🐛 Troubleshooting

### Services won't start
1. Check MongoDB: `sudo service mongodb status`
2. Check Redis: `sudo service redis-server status`
3. Verify environment variables in `.env` files
4. Check logs: `tail -f /var/log/supervisor/*.err.log`

### Port already in use
```bash
# Kill process on port
sudo lsof -ti:3000 | xargs kill -9
sudo lsof -ti:8001 | xargs kill -9
sudo lsof -ti:8002 | xargs kill -9
```

### Dependencies issues
```bash
npm install --legacy-peer-deps
```

## 📚 Documentation

- [Project Structure](./PROJECT_STRUCTURE.md) - Detailed structure documentation
- [Chat API Docs](http://localhost:8001/chat/v1/docs) - Swagger API documentation
- [Tools API Docs](http://localhost:8002/tools/v1/docs) - Swagger API documentation

## 🔐 Security

⚠️ **IMPORTANT**:
- Change `JWT_SECRET_KEY` before deploying to production
- Never commit `.env` files
- Keep all API keys secure
- Use HTTPS in production
- Enable rate limiting in production

## 📝 License

See [LICENSE.md](./LICENSE.md)

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request
