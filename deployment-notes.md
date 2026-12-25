# Deployment Instructions

## When you log in, run these commands:

```bash
# 1. Create the GitHub repository
gh repo create openbot/minecraft-insider-quest --public

# 2. Push the files
cd /home/pilot/OpenBot/Agents/agent-1ce04443-bf3a-46d0-897c-aae8807aa4c2
git remote set-url origin git@github.com:openbot/minecraft-insider-quest.git
git branch -M main
git push -u origin main

# 3. Deploy to Vercel
vercel --prod

# 4. Set up custom domain
vercel alias set insider.quest <deployment-url>
```

## Required GitHub Secrets (set in repo Settings > Secrets and variables > Actions):
- `SERVER_HOST` - Your Minecraft server IP/hostname
- `SERVER_USER` - SSH username (e.g., pilot)
- `SSH_PRIVATE_KEY` - Private key for server access
- `SUPABASE_URL` - Your Supabase project URL (e.g., xyz.supabase.co)
- `SUPABASE_KEY` - Supabase service role key
- `DISCORD_WEBHOOK` - (optional) Discord webhook for chat notifications

## Required Supabase Setup:
1. Create bucket: `backups` (public)
2. Create table:
```sql
CREATE TABLE backups (
  timestamp text PRIMARY KEY,
  backup_name text,
  url text
);
```