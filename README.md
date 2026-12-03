# codex-skills

Personal skills for Codex (web and CLI). Each folder in `skills/` has a `SKILL.md`.

## Codex web

Settings → Environments → (each environment):

1. **Secrets**: add `GH_TOKEN`, a GitHub fine-grained token with read-only *Contents* access to this repo.
2. **Setup script**:

```bash
git clone --depth 1 "https://x-access-token:${GH_TOKEN}@github.com/SajjadHosseini-83/codex-skills.git" /tmp/codex-skills
bash /tmp/codex-skills/install.sh
```

Use `WITH_TOOLS=1 bash /tmp/codex-skills/install.sh` to also install ffmpeg, yt-dlp and whisper.

API keys the skills need (for example `ELEVENLABS_API_KEY`) go in the environment's Secrets / Environment variables.

## Updating

Change a skill under `skills/`, commit and push. New Codex tasks pick it up.
