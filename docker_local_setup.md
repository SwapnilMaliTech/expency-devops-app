# Docker desktop - local project build containers

## Single Bash script file (`start.sh` - Linux/macOS)

**Make it executable and run it:**

```bash
chmod +x start.sh
./start.sh
```

**Verification:** Confirm the final `docker ps` output shows `mongo`, `redis`, `backend`, and `frontend` all with status `Up`, then open `http://localhost:3002`.
