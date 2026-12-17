# Bash Automation Scripts

Simple Bash scripts that automate routine server tasks.

## Scripts
| Script | What it does |
|---|---|
| backup.sh | Creates a timestamped .tar.gz backup and deletes backups older than 7 days |
| cleanup_logs.sh | Deletes .log files older than N days |
| disk_alert.sh | Logs an alert when disk usage passes a threshold |

## How to run
```bash
chmod +x *.sh
./backup.sh [source_folder] [backup_folder]
./cleanup_logs.sh [log_folder] [days]
./disk_alert.sh [threshold_percent]
```

## Schedule with cron
```
0 2 * * * /path/to/backup.sh
```

## What I learned
- Variables, arguments and default values
- Conditions and exit codes
- tar, find, df and awk
- Scheduling with cron

## Future improvements
- Send real email or Slack alerts
- Add logging for every run