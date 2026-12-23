# 写中文念英文

用 Claude 练英语听力：屏幕上是中文，耳朵里是英文，内容一样。听不懂的时候，看一眼中文就明白了。

![屏幕显示中文，声音念英文](docs/demo.png)

English: a Claude skill for English listening practice. Replies are shown in Chinese while you hear the same content in English, on a Claude voice call or with the voice built into Windows or macOS. No API key needed.

## 安装

用 Claude Code，在终端里运行，然后新开一个会话。

Windows（PowerShell）：

```powershell
git clone https://github.com/henry-haoran-han/speak-english-show-chinese "$env:TEMP\sesc"; New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\skills" | Out-Null; Copy-Item -Recurse -Force "$env:TEMP\sesc\speak-english-show-chinese" "$env:USERPROFILE\.claude\skills\"
```

macOS：

```sh
git clone https://github.com/henry-haoran-han/speak-english-show-chinese /tmp/sesc && mkdir -p ~/.claude/skills && cp -R /tmp/sesc/speak-english-show-chinese ~/.claude/skills/
```

用 Claude 桌面版或网页版：下载 [speak-english-show-chinese.skill](https://github.com/henry-haoran-han/speak-english-show-chinese/raw/main/speak-english-show-chinese.skill)，在设置里的 Skills 页面上传。

## 使用

对 Claude 说“写中文念英文”打开，说“别念了”关闭。

| 方式 | 谁来念英文 | 测试情况 |
| --- | --- | --- |
| Claude 语音通话 | 通话里的声音 | 已在 Windows 桌面版测试 |
| 在 Claude Code 里打字，Windows | Windows 自带的英文语音 | 已测试 |
| 在 Claude Code 里打字，macOS | macOS 自带的英文语音 | 未在真机上测试 |

通话优先。在 Windows 上，通话开着时系统语音不会出声；念到一半开始通话，它会马上停。

## 限制

通话里的声音会跟着屏幕上的中文说英文，但不保证逐字对应。打字时用的是系统语音，不能换成通话里的声音。Windows 需要装有英文语音，可以在“设置 → 时间和语言 → 语音”里添加。

## 反馈

用着有问题，或者想要别的语言，欢迎开 issue。觉得有用，点个 star，能让更多学英语的人看到。

## 许可证

[MIT](LICENSE)
