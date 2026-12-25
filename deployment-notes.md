# Deployment Instructions

## Step 1: GitHub Repo ✅ DONE
**Created**: https://github.com/tylera2435/minecraft-insider-quest

## Step 2: Deploy to Vercel

```bash
# Login (if not already)
vercel login

# Deploy
cd /home/pilot/OpenBot/Agents/agent-1ce04443-bf3a-46d0-897c-aae8807aa4c2
vercel --prod

# Set up custom domain (after deployment)
vercel alias set insider.quest <deployment-url>
```

## Step 3: Set GitHub Secrets
Go to: https://github.com/tylera2435/minecraft-insider-quest/settings/secrets/actions

Add these secrets:
- `SERVER_HOST` - Your Minecraft server IP/hostname
- `SERVER_USER` - SSH username (e.g., pilot)
- `SSH_PRIVATE_KEY` - Private key for server access
- `SUPABASE_URL` - Your Supabase project URL (e.g., xyz.supabase.co)
- `SUPABASE_KEY` - Supabase service role key
- `DISCORD_WEBHOOK` - (optional) Discord webhook for chat notifications

## Step 4: Supabase Setup
1. Create bucket: `backups` (public)
2. Create table:
```sql
CREATE TABLE backups (
  timestamp text PRIMARY KEY,
  backup_name text,
  url text
);
```

## Repo Files:
```
.github/workflows/minecraft-backup-supabase.yml  # Backup automation
scripts/                                              # Windows scripts
website/index.html                                   # Landing page
vercel.json                                        # Vercel config
```