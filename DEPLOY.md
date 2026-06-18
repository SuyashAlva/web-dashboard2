# Deploying CUPI to a public URL

The app is a **single deployable**: the Node server serves both the API/WebSocket
and the built React client, so you get **one public URL** with real-time updates
working out of the box. No environment wiring between two services.

Prerequisite: push this repo to GitHub first (see the bottom of the main README
for the exact `git` commands).

---

## Option A — Render (recommended, free, ~5 min)

Render supports WebSockets on its free web service and reads the included
`render.yaml`, so this is the least-effort path.

1. Go to https://render.com and sign in with GitHub.
2. Click **New +** → **Blueprint**.
3. Pick your `cupi-trading-dashboard` repo. Render detects `render.yaml`.
4. Click **Apply**. It runs `npm install && npm run build`, then `npm start`.
5. When the build finishes you get a public URL like
   `https://cupi-trading-dashboard.onrender.com` — that's your link.

Notes: the free instance sleeps after inactivity and takes ~30–50s to wake on the
first request — fine for a demo, just open it a minute before you show it. Render
injects `PORT` automatically and generates `JWT_SECRET` for you.

### Render without the blueprint (manual)
New + → **Web Service** → pick the repo → set:
- Build command: `npm install && npm run build`
- Start command: `npm start`
- Add env var `JWT_SECRET` = any long random string.

---

## Option B — Railway (also ~5 min)

1. https://railway.app → **New Project** → **Deploy from GitHub repo**.
2. Select the repo. Railway uses the included `Dockerfile` (or autodetects Node).
3. In **Variables**, add `JWT_SECRET` = a long random string.
4. Open **Settings → Networking → Generate Domain** to get your public URL.

## Option C — Fly.io (CLI)

```bash
npm i -g flyctl
fly launch          # detects the Dockerfile; pick a name/region, say no to DBs
fly secrets set JWT_SECRET=$(openssl rand -hex 32)
fly deploy
```

---

## Verify after deploy

- Visiting the URL shows the CUPI hero.
- `https://<your-url>/api/health` returns `{"ok":true,...}`.
- Sign in with any email → prices stream live (CUPI100 climbs).
- Open the URL in a second browser/incognito with a different email to show
  independent, per-user streams.

## Local production preview (same thing, on your machine)

```bash
npm install
npm run build
npm start          # serves the built app on http://localhost:8080
```
