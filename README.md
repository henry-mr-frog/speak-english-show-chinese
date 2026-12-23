# 写中文念英文

Claude Code 的一个 skill。语音通话的时候，屏幕上出中文，耳朵里是英文，说的是同一段话。做给在国外读书、听力还跟不上的人用。

说“写中文念英文”打开，之后每句回答都是这样，换话题也不会断。单独发“停下”两个字才关掉。

英文是通话里的声音在说，意思一样，但不会逐字对上。没开通话的时候只写中文，不出声。想听某一段就说“念给我听”，用系统自带的 TTS 念，Windows 是 SAPI，macOS 是 `say`，不用 API key。

Windows 上开着通话时脚本不会出声，念到一半接通了也会停，不然两个声音会叠在一起。macOS 的脚本没做这个检测。

## 安装

```sh
git clone https://github.com/henry-mr-frog/speak-english-show-chinese
```

把里面的 `speak-english-show-chinese` 文件夹复制到 `~/.claude/skills/`（没有就建一个），重开会话。

桌面版和网页版下载 [.skill 文件](https://github.com/henry-mr-frog/speak-english-show-chinese/raw/main/speak-english-show-chinese.skill)，在设置的 Skills 里上传。

## 注意

- Windows 要装英文语音，没有的话去 设置 > 时间和语言 > 语音 里加
- macOS 的脚本还没在真机上跑过，有问题开 issue
- 想换语言、声音、语速，直接改 `SKILL.md` 和 `scripts` 就行

和 Claude 一起写的。MIT。

---

Chinese on screen, English out loud. A Claude Code skill for listening practice, made for Chinese students abroad.
