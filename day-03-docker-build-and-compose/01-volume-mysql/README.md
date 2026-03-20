# Volume MySQL Lab

This lab turns the Day 3 volume lesson into a safe Compose example.

## Files

- `compose.yaml`: MySQL with a named volume
- `.env.example`: placeholder environment variables
- `backup/school-backup.sql`: sample SQL export for restore drills

## Suggested commands

```bash
cp .env.example .env
docker compose up -d
docker compose exec db mysql -uroot -p"$MYSQL_ROOT_PASSWORD" school < backup/school-backup.sql
docker compose down
docker compose up -d
docker compose exec db mysql -uroot -p"$MYSQL_ROOT_PASSWORD" -e "SHOW TABLES IN school;"
```

## Practice goals

- Observe that the named volume survives `docker compose down`
- Restore the sample SQL dump after the first start
- Inspect the volume with `docker volume ls` and `docker volume inspect`
