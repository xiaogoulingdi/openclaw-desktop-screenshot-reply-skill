---
name: desktop-screenshot-reply
description: Take a desktop screenshot on an OpenClaw host and send the resulting image back into chat. Use when the user asks for a desktop screenshot, current screen capture, or wants the screenshot sent back in the conversation. Intended for OpenClaw setups where a local screenshot helper returns a file path and media is returned by replying with a standalone MEDIA:/absolute/path line.
---

# Desktop Screenshot Reply

Use this skill to capture the current desktop and return the image to the user in chat.

## Workflow

1. Run `scripts/take_and_print_media.sh`.
2. Read stdout.
3. Reply briefly to the user.
4. Put the emitted `MEDIA:` line in the reply on its own line exactly as returned.

## Bundled script

The script calls a local screenshot helper, validates the returned file path, and prints:

```text
MEDIA:/absolute/path/to/file.png
```

## Local assumptions

This skill assumes all of the following are true on the target OpenClaw host:

- `/home/why/.openclaw/workspace/bin/desktop-screenshot` exists and is executable
- that helper prints the screenshot file path to stdout
- OpenClaw sends media when the assistant reply contains a standalone `MEDIA:/...` line

## Rules

- Do not alter the `MEDIA:` line.
- Do not wrap the `MEDIA:` line in markdown.
- Keep the surrounding reply short.
- If the script fails, report failure plainly.
