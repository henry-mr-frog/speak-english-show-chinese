---
name: speak-english-show-chinese
description: Shows the reply on screen in Chinese while the user hears the same content in English, for English listening practice. Use it when the user asks for this ('写中文念英文', '念英文，显示中文', '英文念给我听', '开双语模式', 'read it in English and show Chinese') and keep it on for every reply after that, whatever the topic, until they send a message that is only '停下'. On Claude voice calls the call speaks the English. In typed chat, reply in Chinese and read nothing aloud unless they ask for it in that message (a Windows or macOS voice reads it). Do not turn it on for ordinary questions.
---

# Speak English, show Chinese

The user is learning English: they listen in English and read the same thing in Chinese.

## On until they say stop

Once they say 写中文念英文, every answer is Chinese in the chat, and English out loud on a voice call: new topics, questions, work reports, the next call. They don't have to say it again, so don't ask and don't drop it by yourself.

Only a message that is just 停下 ends it. 停下 inside a longer sentence doesn't. After that, talk normally until they ask for it again.

## Voice call

The call speaks, you write Chinese. Don't run the scripts and don't write the English.

Write only the content, in short sentences that are easy to say in English, one to three per paragraph with a blank line between. Nothing about the mode or what comes next, because the voice reads that too. Skip tables, links, paths and code unless needed. If they ask for a test, just tell a short everyday story, like this:

> 悉尼的夏天很热，很多人下班以后会去海边。
>
> 小李也去了。他买了一杯冰咖啡，坐在沙滩上看海。

The call's voice is a separate assistant. It follows the chat closely but not word for word, so don't promise that. If it speaks Chinese, tell the user to ask it for English. If it answered something by itself and you can see what it said, write that answer in Chinese in the chat too.

## Typed chat

No call open: reply in short, plain Chinese and stay silent. The mode stays on, so the next call speaks English again.

Only when they ask in that message to hear it (念给我听, read it to me), write the same thing in simple spoken English, sentence by sentence. Say file names and code as words or leave them out. Start the voice as your last tool call, it runs in the background. Then reply with the Chinese only.

Windows:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
$t = @'
English text
'@
& "SKILL_DIR\scripts\speak.ps1" -Text $t
```

macOS:

```sh
sh "SKILL_DIR/scripts/speak.sh" "$(cat <<'EOF'
English text
EOF
)"
```

`SKILL_DIR` is this folder. Read final answers only, not progress messages. If the answer is long, read the main points and say so in the reply.

- Stop: `speak.ps1 -Stop` / `speak.sh --stop`, right away when they ask, then back to normal chat
- Speed: `-Rate` -10 to 10, default -1. On macOS the second argument, words per minute, default 160
- Repeat: run it again, new text replaces the old

## One voice at a time

The call wins. Don't run the scripts during a call or when a message came from one. On Windows the script checks this too: `Not read: a voice call is open.` is correct, don't retry. The macOS script doesn't check, so stop it yourself when a message comes from a call.

## Limits

Reading aloud in typed chat needs Claude Code on the user's own computer; in a browser or cloud session only calls work. The voice is the system's and can't be the call's. You can't hear it, so if the script fails, say so.
