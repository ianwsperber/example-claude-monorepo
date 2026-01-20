# Example Project

This project demonstrates a simple frontend-backend integration using Next.js and Express.js.

## Submodules

- **example-claude-submodule-frontend**: Next.js 16 application (port 3000)
- **example-claude-submodule-backend**: Express.js server (port 3001)
- **example-claude-submodule**: Generic example submodule

## Development

Start both services for local development:

```bash
# Terminal 1 - Backend
cd example-claude-submodule-backend
npm install && npm start

# Terminal 2 - Frontend
cd example-claude-submodule-frontend
npm install && npm run dev
```

## Cross-Repo Considerations

When making changes that span frontend and backend:
1. Ensure API contracts are defined before implementation
2. Update both repos in the same PR when possible
3. Test end-to-end integration locally before committing
