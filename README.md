# Factor

Simple invoicing app.

- `back/`: NestJS + Prisma API (was [factor-back](https://github.com/pabloubeiracarramal/factor-back))
- `front/`: React + Vite + antd UI (was [factor-front](https://github.com/pabloubeiracarramal/factor-front))
- `backup/`: nightly restic backup of the database
- `compose.yaml`: the production stack

Both apps keep their own `package.json`, so work inside each folder as before
(`cd back && npm run start:dev`, `cd front && npm run dev`).

## Deploy

```sh
cp .env.example .env                       # fill in
cp backup/backup.env.example backup/backup.env && chmod 600 backup/backup.env
echo '<restic password>' > backup/restic-pass && chmod 600 backup/restic-pass
docker compose up -d --build
```
