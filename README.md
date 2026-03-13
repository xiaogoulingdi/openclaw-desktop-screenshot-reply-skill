# OpenClaw Desktop Screenshot Reply Skill

- English: [README.md](./README.md)
- 中文： [README.zh-CN.md](./README.zh-CN.md)

An OpenClaw skill that captures the current desktop and sends the screenshot back to chat.

## Included skill

- `skills/public/desktop-screenshot-reply`

## Purpose

Use this skill when a user asks for:

- a desktop screenshot
- the current screen
- “send me the screenshot again”
- a screenshot returned directly in the chat conversation

The skill is designed for OpenClaw environments where a local helper command captures the desktop and prints the absolute file path of the generated image.

The skill then emits:

```text
MEDIA:/absolute/path/to/file.png
```

OpenClaw can use that standalone line to return the image into chat.

## Repository layout

```text
.
├── README.md
├── README.zh-CN.md
├── desktop-screenshot-reply.skill
└── skills/
    └── public/
        └── desktop-screenshot-reply/
            ├── SKILL.md
            └── scripts/
                └── take_and_print_media.sh
```

## Portability

This repository is meant to be reusable by other OpenClaw users.

The screenshot command is **not hardcoded to one machine** as the primary configuration mechanism. Instead, set:

```bash
export OPENCLAW_SCREENSHOT_CMD=/absolute/path/to/your/screenshot-helper
```

Your helper command should:

1. capture the current desktop
2. write the image to disk
3. print the **absolute path** of the created image to stdout
4. exit with non-zero status on failure

### Example helper behavior

Example output:

```text
/tmp/current-screen.png
```

Then the bundled script converts it into:

```text
MEDIA:/tmp/current-screen.png
```

## Default fallback

If `OPENCLAW_SCREENSHOT_CMD` is not set, the script falls back to:

```text
/home/why/.openclaw/workspace/bin/desktop-screenshot
```

That fallback exists for the original development environment only. Other users should set `OPENCLAW_SCREENSHOT_CMD` explicitly.

## Install / use

### 1. Configure a screenshot helper

```bash
export OPENCLAW_SCREENSHOT_CMD=/absolute/path/to/your/screenshot-helper
```

### 2. Install the skill into your OpenClaw skills directory

Copy or install this folder so that OpenClaw can see:

```text
skills/public/desktop-screenshot-reply/
```

### 3. Let the agent use the skill

Typical triggers:

- desktop screenshot
- capture the current screen
- send the screenshot back
- 给我电脑截图
- 桌面截图
- 再发一下截图

## Packaged artifact

This repository also includes a packaged artifact:

- `desktop-screenshot-reply.skill`

## Notes

This skill intentionally stays thin. It standardizes the OpenClaw reply workflow instead of implementing OS-specific screenshot logic itself.
