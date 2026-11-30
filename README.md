# mplus-api

Python backend that generates Mythic+ stats snapshots for [mplus-ui](https://github.com/hoffm670/mplus-ui).

## Execution (GitHub Actions)

This repository is configured to run automatically via **GitHub Actions** in [`.github/workflows/daily_snapshot.yml`](.github/workflows/daily_snapshot.yml):

- **Schedule:** Runs daily at `13:00 UTC` (8:00 AM US Central), and can also be triggered manually via `workflow_dispatch` (with optional `season` and `expansion_id` overrides).
- **Entrypoint:** Runs `python app/run_snapshot.py` on Python 3.13 using the pinned dependencies in `requirements-frozen.txt`.
- **Secrets & Variables:**
  - `FIREBASE_ADMIN_KEY` (Repository Secret): Firebase service account JSON written at runtime.
  - `CURRENT_SEASON` / `CURRENT_EXPANSION_ID` (Repository Variables): Default season configuration.

## Updating Dependencies

Direct dependencies are listed in `requirements.txt`, and exact pinned versions are locked in `requirements-frozen.txt`. To regenerate `requirements-frozen.txt`:

```bash
./generate-frozen.sh
```

## Deprecated: Docker Deployment

The Docker-based deployment setup (`Dockerfile`, `Dockerfile.pi`, `build_tag_push.sh`, and `redeploy.sh`) is **deprecated** and no longer actively deployed now that snapshots run via GitHub Actions. (`Dockerfile.freeze` is still used locally by `generate-frozen.sh` to generate `requirements-frozen.txt`.)
