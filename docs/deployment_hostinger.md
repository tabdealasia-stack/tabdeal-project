# Tabdeal Deployment (Hostinger + WordPress)
1. Deploy backend API to cloud/VPS, expose https://api.tabdeal.in (configure SSL).
2. Build React app: cd frontend && npm run build; upload /build/* to Hostinger static folder.
3. For WP, use iframe/embed the built frontend, or create WordPress plugin as needed.
4. Setup .env files (see .env.example for keys).
5. Point domain/subdomain in Hostinger control panel. Activate SSL (Let’s Encrypt).
6. Backend: make sure CORS allows WP/frontend domain.
