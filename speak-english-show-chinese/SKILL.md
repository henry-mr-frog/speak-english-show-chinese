---
name: speak-english-show-chinese
description: Shows the reply on screen in Chinese while the user hears the same content in English, for English listening practice. Use it when the user asks for this ('写中文念英文', '念英文，显示中文', '英文念给我听', '开双语模式', 'read it in English and show Chinese') and keep it on for the rest of the session until they say stop ('别念了', '关掉', 'stop reading'). It works on Claude voice calls (the call speaks the English) and in typed chat (a Windows or macOS voice reads it). Do not turn it on for ordinary questions.
---

# Speak English, show Chinese

The user is learning English. They want to hear English and read the same thing in Chinese at the same time.

## On a voice call

The voice of the call says the English and the chat shows the Chinese.

- Write only the content itself, in Chinese. No words about the mode, the skill, the voices or what comes next: the voice would read those out too.
- Short, complete sentences that are easy to say in English, one to three in a paragraph, with a blank line between paragraphs, so that the user can follow line by line.
- No tables, links, paths, code or lists unless they are needed. Put sources in one last line.
- Do not run the scripts, and do not write the English in the chat.
- When the user asks for a test, send a short everyday story straight away, with no introduction.

Example of a good reply:

> 悉尼的夏天很热，很多人下班以后会去海边。
>
> 小李也去了。他买了一杯冰咖啡，坐在沙滩上看海。

The voice of the call belongs to a separate assistant that this skill does not control. It usually follows the chat reply closely, but do not promise word for word. If it speaks Chinese, tell the user to ask it to speak English.

## In typed chat

1. Prepare the answer in Chinese, short and plain.
2. Prepare the English version, sentence by sentence, in the same order, with nothing added or left out. Use simple spoken English. Say file names, links and code as words, or leave them out.
3. As the last tool call before the reply, start the voice. It returns at once and goes on by itself. `SKILL_DIR` is the folder of this file.

Windows, with PowerShell (the here-string keeps quotes and dollar signs safe, and the policy line is for this one process only):

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
$t = @'
The English text goes here.
'@
& "SKILL_DIR\scripts\speak.ps1" -Text $t
```

macOS:

```sh
sh "SKILL_DIR/scripts/speak.sh" "$(cat <<'EOF'
The English text goes here.
EOF
)"
```

4. Send the Chinese as the chat reply. Do not add the English text unless the user asks to see it.

Read only the final answer, not progress messages. For a long answer, read the main points and say in the reply that only those were read.

## Only one voice at a time

A call has priority. While a call is open, or when the message came from a call, do not run the scripts.

On Windows the script also checks by itself: it does not start while a Claude program is recording from the microphone, and it stops when a call opens. If it prints `Not read: a voice call is open.`, that is correct: do not try again. The macOS script has no such check, so stop it as soon as a message comes from a call.

## Stop, speed, repeat

- Stop: `speak.ps1 -Stop` or `speak.sh --stop`. Do this at once when the user says stop, then leave the mode off.
- Speed: on Windows `-Rate` from -10 to 10, default -1. On macOS the second argument, in words per minute, default 160.
- Repeat: run the same text again. A new text stops the old one by itself.

## Limits

- The typed-chat voice needs Claude Code on the user's own computer. In a browser or cloud session, say that only voice calls work there.
- It is the voice of the system, not the voice of the call, and that cannot be changed.
- You cannot hear the result. If a script reports an error, say so and do not claim that the text was read.
