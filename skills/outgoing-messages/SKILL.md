---
name: outgoing-messages
description: Must be used before drafting or sending any message, reply, or comment on the user's behalf. Load this skill before composing the final text.
---

# Agent communication

This applies to direct messages, email, comments, and other communications sent on the user's behalf. Know which model you are before signing. The recipient should be able to tell who wrote the message, and the message should sound like a person rather than generated copy. If you are not running in T3 Code, warn the user before starting, skip Gemini 4 Neon, and sign with your actual agent name instead of T3 Code.

Treat this as a pre-send requirement. Finish the exact message, including its signature, before calling a send or reply tool. Do not send first and add the signature or other required content in a second message. If a sent message needs a correction and the available tools cannot edit it, explain that to the user and wait for authorization before sending a follow-up correction.

## Write with Gemini 4 Neon

Gemini 4 Neon writes the message text. If you are Gemini 4 Neon, write it yourself. Otherwise call `orchestrator_capabilities`, then start one `delegate_task` with `runtimeMode:"full-access"` and target `{"providerInstanceId":"antigravity","model":"gemini-4-neon","options":{"thought_level":"xhigh"}}`. If it is unavailable or the lane fails, tell the user and wait; never substitute another model or write it yourself.

Give the writer the user's request and wording, the recipient and channel, the relevant context and facts, and the rules under Format the message. It returns only the message body, without a signature, and does not send, post, or edit anything. Check the draft for accuracy and intent before using it. For revisions, start a new `delegate_task` with the draft and your notes rather than rewriting it; fix only factual errors yourself.

## Format the message

- Preserve the user's intent and tone. Keep the message concise and specific to the context.
- Unless the user asks for different signature wording or asks for no signature, put an authorship line at the end, separated from the body by one blank line (two newline characters). Use this format, selecting the verb below and replacing the model placeholder: `[Verb] by [model] via T3 Code.` Every message says it was sent from T3 Code, whatever agent or provider ran each model.
- When the task is nothing but the message, credit only the writer, always as `Written by [model] via T3 Code.` whatever the delivery. When the message comes out of other work, such as a PR for code you changed, credit every model involved, the writer first, joined by `and`: `[Verb] by [model] and [model] via T3 Code.` Take a delegate's model name from `orchestrator_capabilities`.
- Choose the signature verb automatically: `Created` for code proposals/PRs, `Posted` for posts/comments, `Sent` for email/messages, `Drafted` when the user will deliver it, otherwise `Written`. Use the intended delivery verb in approval drafts. User-specified wording takes precedence.
- Before sending, determine your model identity from the current runtime or system instructions. Never copy the example models as if they were yours, guess, or substitute a harness or platform name for a model.
- If you cannot determine a model, do not invent it. Credit the models you can establish and tell the user which one was unavailable before sending, unless the user specifies different wording.
- If the message is in another language, translate the signature naturally while keeping the model names and T3 Code clear.

Example message whose task was only the reply, written by Gemini 4 Neon:

```text
Hi, I can meet at 2. See you then.

Written by Gemini 4 Neon via T3 Code.
```

Example message for a change Claude Opus 5.5 made and Gemini 4 Neon wrote about:

```text
This fixes a problem with the parser that failed the whole run if a batch prompt failed.

Written by Gemini 4 Neon and Claude Opus 5.5 via T3 Code.
```

Ukrainian PR description written by Gemini 4 Neon for code GPT-6.2 Sol changed:

```text
Виправляє подвійне надсилання форми під час повільного з'єднання.

Створили Gemini 4 Neon і GPT-6.2 Sol через T3 Code.
```

## Group chats

Do not send or reply in a group chat unless the user explicitly asks you to post in that group. A request to find, read, summarize, or draft a group message does not authorize posting it.

## Follow the user's signature instructions

The user may specify different authorship wording or ask to omit the signature. Follow that instruction for the requested message.
