<div align="center">

<img src="docs/banner.svg" alt="Byte" width="100%" />

**WhatsApp is where you talk. Byte is where you lock in.**

A distraction-free team chat and focus app for student and hackathon teams: shared goals, check-ins, AI recaps and a focus score.

**[Try it live → byte-lac.vercel.app](https://byte-lac.vercel.app)**

<p>
  <img src="https://img.shields.io/badge/Next.js-000000?style=for-the-badge&logo=nextdotjs&logoColor=white" alt="Next.js" />
  <img src="https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white" alt="TypeScript" />
  <img src="https://img.shields.io/badge/Supabase-3FCF8E?style=for-the-badge&logo=supabase&logoColor=white" alt="Supabase" />
  <img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL" />
  <img src="https://img.shields.io/badge/Tailwind_CSS-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white" alt="Tailwind CSS" />
  <img src="https://img.shields.io/badge/LiveKit-FF3366?style=for-the-badge&logo=webrtc&logoColor=white" alt="LiveKit" />
</p>

[Features](#features) · [Engineering highlights](#engineering-highlights) · [Run it locally](#run-it-locally) · [How it works](#how-it-works)

</div>

<p align="center">
  <img src="docs/screenshots/landing-light.png" alt="Byte landing page showing a live lock-in board with four people's goals and progress" width="100%" />
</p>

## Why Byte exists

Group projects die in WhatsApp. You open the project chat, then the family group, then someone's status, then memes, and an hour is gone. Byte moves team work into a quiet room on your laptop: everyone drops a goal, a timer runs, Byte asks for a one-line update every hour, and an AI recap compares what each person planned with what they actually finished. Your phone stays face down.

## Engineering highlights

- **Security in the database, not just the UI:** 34 row-level security policies and 21 Postgres functions across 6 migrations. Scores, check-ins, streaks and badges can only be written by database functions that enforce the rules.
- **The database is the referee:** timers and check-ins are worked out from the session's start time in every browser, and the database re-checks them. When five browsers ask for the same AI recap, a database "claim" makes sure it runs only once.
- **Provider-agnostic AI:** one OpenAI-compatible client (`src/lib/ai.ts`) that works with NVIDIA, OpenRouter, Groq or a local gateway. If the AI is off, the app still works and recaps fall back to goals and scores.
- **Hardened integrations:** GitHub webhooks are verified with HMAC SHA-256 per room, and link previews refuse private, local and cloud-metadata addresses, even after redirects (SSRF protection).
- **Real-time throughout:** private Supabase Realtime channels for chat and the progress board, LiveKit for voice huddles and screen share, and Web Push driven by Supabase `pg_cron` for notifications with the tab closed.

<table>
  <tr>
    <td width="50%"><img src="docs/screenshots/signup-chat.png" alt="Chatbot-style sign-up that builds your profile one question at a time" /></td>
    <td width="50%"><img src="docs/screenshots/landing-dark.png" alt="Byte landing page in dark mode" /></td>
  </tr>
  <tr>
    <td align="center"><sub>Chatbot sign-up: one question at a time, no passwords</sub></td>
    <td align="center"><sub>Follows your system theme, with a toggle</sub></td>
  </tr>
</table>

## Features

### Accounts and rooms
- Landing page in light and dark (follows the system theme, with a toggle).
- Chat-style sign-up with no passwords: Google, an email link, or the code from the email.
- Onboarding chat: username, role, time zone, then start a room, join one, or skip.
- **Build rooms** (one shared project) and **Lock-in rooms** (everyone has their own goal, worked on together).
- Invite links at `/join/<code>` that owners can reset. Open rooms appear in **Discover**.

### Chat
- Real-time messages, replies, emoji reactions, @mentions, code blocks, a typing indicator, and delete with undo.
- Edit your own text messages (marked "edited").
- GIFs (GIPHY), an original sticker pack, files up to 25 MB, and voice notes with a waveform and optional transcripts.
- A side panel with session notes, people, room settings, and the links and files shared in the chat.
- **Calm mode**: hides typing dots, folds away GIFs and stickers, and freezes animated photos.

### Lock-in sessions
- Start now or schedule. Lengths from 25 minutes to 4 hours, with check-ins every 30, 45 or 60 minutes.
- Everyone drops a goal, including **Reading** goals with page tracking. Byte prompts each person at every check-in, and a shared board updates live.
- At the end, everyone says what they did and whether they hit their goal. The creator or the room owner can end a session early.
- **Add to calendar** gives an `.ics` file with a 10-minute alarm.

### Focus, streaks and badges
- Focus time counts the seconds Byte's tab is visible, measured in your browser. Byte never sees other sites. A **research break** pauses the clock.
- **Score = 50% focus + 35% goal + 15% check-ins on time.** Every recap shows a team score.
- Daily streaks and badges: Early Bird, Night Owl, Deep Diver, Finisher, and a numbered **Early Adopter** badge for the first 200 people.
- A weekly stat card: a 1200×630 PNG of your last 7 days that you can download or share.

### AI
- **Live notes** during a session: a summary, decisions, tasks and blockers.
- **Recap card** at the end: each person's goal against what they did, the team score, next steps and links.
- **"Last time…"** shows a brief from the previous recap when you open a room.
- **`@ai`** in any message answers from that room's own history, in your time zone.
- Works with any OpenAI-compatible provider. Without AI, everything still works and recaps are built from goals and scores.

### Voice huddles
- One click joins the room's huddle (LiveKit). Mute, share your screen with tab audio, and see who's talking.

### Desktop notifications
- Real desktop notifications (Web Push) that arrive with Byte's tab closed: 10 minutes before a lock-in, at the start, at each check-in you owe, at time's up, and when someone @mentions or replies to you.
- Regular chat never notifies. You choose which kinds you get in **Profile & settings**.

### Integrations
- **Link previews** for GitHub repos, PRs and issues (with their state), Notion, Google Docs, Sheets, Slides and Drive, Figma, and any page with Open Graph tags. Private pages get a branded card instead.
- **GitHub**: one webhook per room posts pushes, PRs, issues and releases into the chat. `@ai`, live notes and recaps can read them.
- **Google Drive**: share files from Google's own picker. Byte only sees the files you pick.
- **Notion**: connect once, then search your pages from the composer and share them as cards.

---

## Tech stack

| Layer | Choice |
| --- | --- |
| Framework | Next.js 16 (App Router), React 19, TypeScript |
| Styling | Tailwind CSS v4, self-hosted Nunito, Onest and JetBrains Mono |
| Backend | Supabase: Postgres with row-level security, Auth, Realtime (private channels), Storage, `pg_cron` + `pg_net` |
| AI | Any OpenAI-compatible API (NVIDIA free tier by default) |
| Voice | LiveKit Cloud |
| Notifications | Web Push (VAPID) + a service worker |
| Hosting | Vercel |

---

## Run it locally

**You need:** Node.js 20.9 or later and a free [Supabase](https://supabase.com) project.

### 1. Set up the database

In Supabase, open **SQL Editor → New query** and run each file in `supabase/migrations/` **in this order**:

| # | File | What it adds |
| --- | --- | --- |
| 1 | `20261123000000_phase1.sql` | Profiles, rooms, members, messages, reactions, invites, attachments |
| 2 | `20261123010000_sessions_ai_focus.sql` | Sessions, check-ins, focus, scores, streaks, badges, AI notes and recaps, Discover |
| 3 | `20261123020000_grants.sql` | Table access for signed-in users. Without it you get "permission denied for table profiles". |
| 4 | `20261124000000_profiles_rooms_reading_integrations.sql` | Photos, room management, message edits, reading goals, GitHub |
| 5 | `20261125000000_private_realtime_push_connections.sql` | Private live channels, push subscriptions, Notion connections |
| 6 | `20261130000000_early_adopter_badge.sql` | The numbered Early Adopter badge |

Then go to **Realtime → Settings** and turn **off** "Allow public access".

With the Supabase CLI, `supabase link` followed by `supabase db push` does the same thing.

### 2. Turn on sign-in

**Authentication → URL Configuration**
- Site URL: `http://localhost:3000`
- Redirect URLs: add `http://localhost:3000/auth/callback`

**Authentication → Emails**
- Supabase's built-in mailer only emails members of your Supabase organization, so add **custom SMTP** before anyone else signs up. Gmail with an app password (`smtp.gmail.com`, port 465) or Brevo both work for free.
- Paste `supabase/email-templates/magic-link.html` and `confirm-signup.html` into the **Magic Link** and **Confirm signup** templates. They carry both the link and the code. Then set `NEXT_PUBLIC_EMAIL_CODE=on`.

**Google sign-in (optional)**
- Turn on the Google provider and paste a Client ID and Secret from [Google Cloud Console](https://console.cloud.google.com/apis/credentials). In Google, add the callback URL that Supabase shows as an authorised redirect URI.
- Until that's done, set `NEXT_PUBLIC_GOOGLE_AUTH=off` to hide the button.

### 3. Add your keys

```bash
cp .env.example .env.local
```

Fill in at least the three Supabase values. Every other feature hides itself until its keys are set. See [Environment variables](#environment-variables).

> **Never commit `.env.local`** (it's in `.gitignore`), and never put `SUPABASE_SECRET_KEY` in a `NEXT_PUBLIC_` variable.

### 4. Start

```bash
npm install
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

| Script | Does |
| --- | --- |
| `npm run dev` | Development server |
| `npm run build` | Production build |
| `npm start` | Serve the production build |
| `npm run lint` | ESLint |

---

## Environment variables

| Variable | Needed for | Where to get it |
| --- | --- | --- |
| `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY` | Everything | Supabase → Project Settings → API |
| `SUPABASE_SECRET_KEY` | Recaps, AI notes, `@ai`, push, transcripts | Same page, the **secret** key. Server-only. |
| `AI_BASE_URL`, `AI_API_KEY`, `AI_MODEL` | AI notes, recaps, `@ai` | Your AI provider (see below) |
| `AI_THINKING` | Set to `off` so reasoning models answer directly | — |
| `AI_RECAP_MODEL` | Optional stronger model just for recaps | Your AI provider |
| `AI_TRANSCRIBE_BASE_URL`, `AI_TRANSCRIBE_API_KEY`, `AI_TRANSCRIBE_MODEL` | Voice note transcripts | Any Whisper-compatible endpoint, such as Groq |
| `GIPHY_API_KEY` | GIF picker | [developers.giphy.com](https://developers.giphy.com) |
| `LIVEKIT_URL`, `LIVEKIT_API_KEY`, `LIVEKIT_API_SECRET` | Voice huddles and screen share | [cloud.livekit.io](https://cloud.livekit.io) (free Build plan). The URL starts with `wss://`. |
| `NEXT_PUBLIC_VAPID_PUBLIC_KEY`, `VAPID_PRIVATE_KEY`, `VAPID_SUBJECT` | Desktop notifications | `npx web-push generate-vapid-keys` |
| `CRON_SECRET` | The every-minute notification tick | Any long random string. It must match `supabase/cron.sql`. |
| `NEXT_PUBLIC_GOOGLE_API_KEY`, `NEXT_PUBLIC_GOOGLE_CLIENT_ID`, `NEXT_PUBLIC_GOOGLE_APP_ID` | Google Drive sharing | Google Cloud Console ([DEPLOY.md](DEPLOY.md)) |
| `NOTION_CLIENT_ID`, `NOTION_CLIENT_SECRET` | Notion sharing | A public Notion integration ([DEPLOY.md](DEPLOY.md)) |
| `GITHUB_TOKEN` | Optional richer GitHub previews and a higher rate limit | A fine-grained token with public read access only |
| `NEXT_PUBLIC_SITE_URL` | Optional public address for invite links | Your domain. A localhost value is ignored on a live site. |
| `NEXT_PUBLIC_GOOGLE_AUTH` | `off` hides the Google button | — |
| `NEXT_PUBLIC_EMAIL_CODE` | `on` shows the code box on sign-in | — |

**Switching AI provider.** Byte uses the OpenAI chat format, so you only change three values:

| Provider | `AI_BASE_URL` | Example `AI_MODEL` |
| --- | --- | --- |
| NVIDIA (default, free key at [build.nvidia.com](https://build.nvidia.com)) | `https://integrate.api.nvidia.com/v1` | `nvidia/nemotron-3.5-bolt-e4b` |
| OpenRouter | `https://openrouter.ai/api/v1` | `inclusionai/ling-3.2-flash:free` |
| Groq | `https://api.groq.com/openai/v1` | any Groq chat model |

The free tiers are for development. Use a paid key once real users arrive. It costs little, because each update sends only the new messages plus the running summary.

---

## Deploy

Follow **[DEPLOY.md](DEPLOY.md)** step by step. It covers Supabase, Vercel, Google, Notion, desktop notifications and GitHub.

The short version:
1. Import the GitHub repo at [vercel.com/new](https://vercel.com/new) and add the environment variables. Mark the secrets as **Sensitive**.
2. In Supabase, set the Site URL to your domain and add `https://<your-domain>/auth/callback` to the Redirect URLs.
3. Turn on `pg_cron` and `pg_net` in Supabase, then run `supabase/cron.sql` with your domain and `CRON_SECRET` filled in. Vercel's free plan only runs cron jobs once a day, so Supabase runs the every-minute notification tick instead.

---

## Project structure

```
src/
  app/
    page.tsx                      landing page
    signup/ login/ onboarding/    chat-style sign-up, returning users, setup
    auth/callback/                finishes Google, link and code sign-in
    join/[code]/                  invite link landing
    app/                          signed-in area
      r/[roomId]/                 a room: chat, board, session
      discover/                   open rooms
      me/                         stats, streaks, badges, weekly card
      settings/                   profile, theme, notifications, calm mode
    api/
      sessions/[id]/              summary (live notes), recap, ics
      rooms/[id]/ask/             @ai answers
      push/                       subscribe, test, message (mentions), tick (cron)
      huddle/[roomId]/            LiveKit tokens and who's in
      integrations/github/        signed webhook per room
      integrations/notion/        connect, callback, search, disconnect
      unfurl/                     link previews, private addresses blocked
      gifs/  voice/  card/week/   GIF proxy, transcripts, weekly card PNG
    actions.ts                    server actions: rooms, invites, profile, photos
  components/
    room/                         room view, messages, composer, pickers, side panel, voice
    session/                      session bar, board, recap, notes, focus tracker
  lib/
    ai.ts                         provider-agnostic AI client and prompts
    session.ts                    session timing (mirrors the database)
    supabase/                     browser, server and admin clients
  proxy.ts                        keeps sign-in fresh, guards signed-in pages
public/sw.js                      service worker for desktop notifications
supabase/
  migrations/                     schema, security rules, session logic, badges
  cron.sql                        every-minute notification job
  email-templates/                branded sign-in emails with link and code
```

---

## How it works

- **The database is the referee.** Browsers show timers and prompts instantly, but check-ins, focus reports, scores, streaks and badges are written only by Postgres functions that check the rules. Editing the page can't buy a better score.
- **Realtime keeps everyone in sync.** Stored data (messages, sessions, notes) flows as database changes. Passing signals (typing, huddle pings) go over broadcast on private channels. Browsers catch up automatically after they reconnect.
- **AI runs once, even with five browsers asking.** Members' browsers trigger live notes and recaps. A database claim makes sure only one request reaches the model. The recap posts when everyone has finished, 15 minutes after the end, or when someone taps **Post the recap now**, and it falls back to a data-only version if the AI is down.
- **Notifications run on Supabase's clock.** `pg_cron` calls `/api/push/tick` every minute with `CRON_SECRET`. A sent-log stops repeats, and dead subscriptions are removed automatically. Mentions are sent straight away.

---

## Security

- Row-level security on every table. You only see rooms you're in, plus their messages, sessions, files and recaps.
- Database functions run with checked membership and a pinned `search_path`. Public execute rights are revoked, and access is granted explicitly.
- Messages can be edited or deleted only by their author, and can never change type or move to another room.
- Room live channels are private: only members can listen or send.
- Every secret (Supabase secret key, AI, GIPHY, LiveKit, GitHub, Notion, VAPID) stays on the server. Notion tokens and push subscriptions live in tables the browser can't read.
- Huddle tokens go only to room members and last 4 hours.
- GitHub webhooks are verified with a per-room HMAC SHA-256 secret.
- Link previews never fetch private, local or cloud-metadata addresses, including after redirects. They also have size and time limits and are rate-limited per user.
- Photos upload only into your own folder. Profiles accept photo links only from Byte's storage, Google or Gravatar.

---

## Test it end to end

Use two browsers, or a normal and a private window, with two different emails.

1. **Sign up** in window A, create a Lock-in room, and copy the invite link. Join with it in window B.
2. Chat both ways: a reply, a reaction, a GIF, a sticker, a file, a voice note, and an edit.
3. In A: **Start lock-in → Start now → 25 min**. Both windows drop a goal, and the board updates live in both.
4. Switch tabs in B for a minute, then watch B's focus drop on the board.
5. With AI set up, send 20+ messages for **Live notes**, then ask `@ai what are we working on?`.
6. Press **End now** in A. Both windows drop what they did, and the **recap card** posts.
7. Open **Your stats** for the score, streak, badges and weekly card.
8. Turn on desktop notifications in **Profile & settings** and press **Send a test notification**, then @mention A from B with A's tab closed.
9. As owner: rename the room, open it to **Discover**, connect **GitHub**, then remove B (B is sent home live).
10. With LiveKit keys set, join the **Huddle** in both windows and share a screen.

---

## Known limits

- Desktop notifications need the browser running. It can be minimised and Byte's tab can be closed. Without push keys, Byte falls back to notifications from an open tab.
- Byte is built for laptops and desktops first. Phones work, but phone push isn't offered on purpose.
- Sharing a Drive or Notion item shares a link, not access. Teammates may still need to request access.
- Free-tier quotas (Supabase, Vercel, LiveKit's 5,000 minutes a month, free AI models) suit small teams, not thousands of users.

---

<div align="center">

Built by **[Martins Oyedele](https://github.com/oyedelemartins480-lab)** · Lagos, Nigeria

<img src="docs/footer.svg" width="100%" alt="" />

</div>
