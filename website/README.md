# Insider Quest Minecraft Landing Page

## Files
- `website/index.html` - Main landing page

## Deployment: Vercel ✅

```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel --prod

# Set up domain alias
vercel alias set insider.quest <deployment-url>
```

Or connect this repo to Vercel dashboard and set `insider.quest` as a custom domain.

## Backup Automation: GitHub Actions + Supabase ✅

### Setup Required Secrets:
1. `SERVER_HOST` - Your Minecraft server IP/hostname
2. `SERVER_USER` - SSH username (e.g., `pilot`)
3. `SSH_PRIVATE_KEY` - SSH private key for server access
4. `SUPABASE_URL` - Your Supabase project URL (e.g., `xyz.supabase.co`)
5. `SUPABASE_KEY` - Supabase service role key
6. `DISCORD_WEBHOOK` - (optional) Discord webhook for chat notifications

### Supabase Setup:
1. Create a bucket called `backups` for storing backup files
2. Create a table `backups`:
   ```sql
   CREATE TABLE backups (
     id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
     timestamp text,
     backup_name text,
     url text
   );
   ```

## Server Join Link
- **Minecraft URI**: `minecraft://join.insider.quest`
- **Server Address**: `join.insider.quest`

## How It Works

| Feature | Implementation |
|---------|---------------|
| Auto backup | GitHub Actions scheduled every 20 min |
| Backup storage | Supabase cloud storage |
| Old backup cleanup | Deletes all but last 2 backups |
| Chat notifications | Discord webhook (if configured) |