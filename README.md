# Factor

Simple invoicing app.

- `back/`: NestJS + Prisma API (formerly the factor-back repo)
- `front/`: React + Vite + antd UI (formerly the factor-front repo)
- `backup/`: nightly restic backup of the database
- `compose.yaml`: the production stack

Both apps keep their own `package.json`, so work inside each folder.

## Development

You need Node and a Postgres database for development only. Never point it at production.

```sh
cd back
cp .env.example .env      # set DATABASE_URL, JWT_SECRET, SESSION_SECRET, Google values
npm ci
npx prisma migrate deploy && npx prisma generate
npm run start:dev         # API on http://localhost:3000

cd ../front
echo 'VITE_API_BASE_URL=http://localhost:3000' > .env
npm ci
npm run dev               # UI on http://localhost:5173
```

In `back/.env`, set `FRONTEND_URL=http://localhost:5173`.

- **The database URL needs `?schema=app`.** The early migrations don't name a schema,
  so without it, a fresh database fails partway through `migrate deploy`.
- **Google login needs a separate dev OAuth client.** Login is Google-only. In
  Google Cloud Console, go to APIs & Services, then Credentials, and create an
  OAuth client ID of type Web application, named for example "factor dev". Add
  `http://localhost:3000/auth/google/callback` as an authorised redirect URI. Put
  its ID and secret in `back/.env` as `GOOGLE_CLIENT_ID` and `GOOGLE_CLIENT_SECRET`.
  Don't reuse the production client. Until this is set, everything works except
  signing in.

## Deploy

```sh
cp .env.example .env                       # fill in
cp backup/backup.env.example backup/backup.env && chmod 600 backup/backup.env
echo '<restic password>' > backup/restic-pass && chmod 600 backup/restic-pass
docker compose up -d --build
```
