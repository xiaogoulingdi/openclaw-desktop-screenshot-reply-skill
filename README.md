# openclaw-desktop-screenshot-reply-skill

OpenClaw skill for capturing the current desktop and sending the image back to chat.

## Included skill

- `skills/public/desktop-screenshot-reply`

## What it does

This skill is designed for OpenClaw environments where:

1. a local screenshot helper command captures the desktop and prints the file path
2. OpenClaw sends media when the assistant reply includes a standalone `MEDIA:/absolute/path` line

Typical trigger phrases:

- 给我电脑截图
- 桌面截图
- 再发一下截图
- 截一下当前桌面并发我

## Files

```text
skills/public/desktop-screenshot-reply/
├── SKILL.md
└── scripts/
    └── take_and_print_media.sh
```

## Default helper command

By default the script uses:

```bash
/home/why/.openclaw/workspace/bin/desktop-screenshot
```

Override it if needed:

```bash
OPENCLAW_SCREENSHOT_CMD=/path/to/your/screenshot-helper ./skills/public/desktop-screenshot-reply/scripts/take_and_print_media.sh
```

## Expected output

```text
MEDIA:/absolute/path/to/file.png
```
