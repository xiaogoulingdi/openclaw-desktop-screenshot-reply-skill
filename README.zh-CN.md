# OpenClaw 桌面截图回传 Skill

这是一个用于 OpenClaw 的 skill，用来截取当前桌面，并把截图直接回传到聊天里。

## 包含的 skill

- `skills/public/desktop-screenshot-reply`

## 作用

当用户提出下面这类请求时，可以使用这个 skill：

- 给我电脑截图
- 桌面截图
- 再发一下截图
- 截一下当前屏幕并发回聊天

这个 skill 适用于这样的 OpenClaw 环境：

- 本地存在一个“截图 helper 命令”
- 这个命令执行后会输出生成图片的**绝对路径**
- OpenClaw 可以通过回复中的单独一行 `MEDIA:/绝对路径` 来发送图片

skill 最终输出的关键格式是：

```text
MEDIA:/absolute/path/to/file.png
```

## 仓库结构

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

## 可移植性说明

这个仓库现在按“别人也能用”的方向整理过了。

**主要配置方式不是写死某台机器路径**，而是通过环境变量：

```bash
export OPENCLAW_SCREENSHOT_CMD=/绝对路径/你的截图命令
```

你的截图 helper 需要满足下面 4 点：

1. 能截取当前桌面
2. 能把图片写到磁盘
3. 把生成图片的**绝对路径**输出到标准输出
4. 失败时返回非 0 退出码

### helper 输出示例

比如它输出：

```text
/tmp/current-screen.png
```

那么仓库里的脚本会进一步转换成：

```text
MEDIA:/tmp/current-screen.png
```

这样 OpenClaw 就可以把图片回传到聊天里。

## 默认回退路径

如果没有设置 `OPENCLAW_SCREENSHOT_CMD`，脚本会回退到：

```text
/home/why/.openclaw/workspace/bin/desktop-screenshot
```

但这个路径只是原作者环境下的兜底值，**不是给别人直接通用的默认值**。

别人要使用时，建议明确设置自己的 `OPENCLAW_SCREENSHOT_CMD`。

## 安装 / 使用

### 1）先配置截图 helper

```bash
export OPENCLAW_SCREENSHOT_CMD=/绝对路径/你的截图命令
```

### 2）把 skill 放进 OpenClaw 能识别的位置

确保 OpenClaw 能看到：

```text
skills/public/desktop-screenshot-reply/
```

### 3）让 agent 触发使用

常见触发语句包括：

- desktop screenshot
- capture the current screen
- send the screenshot back
- 给我电脑截图
- 桌面截图
- 再发一下截图

## 打包产物

仓库里也包含打包好的文件：

- `desktop-screenshot-reply.skill`

## 说明

这个 skill 故意做得很薄。

它的目标不是去实现跨平台截图逻辑，而是把 OpenClaw 里“截图并回传”的流程标准化：

1. 调用本地截图命令
2. 校验返回路径
3. 输出 `MEDIA:` 行
4. 让 OpenClaw 发图
