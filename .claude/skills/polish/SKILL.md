---
name: polish
description: Polish one settled draft for other people with the polisher agent.
disable-model-invocation: true
argument-hint: "[file path, URL or name of the draft]"
---

Polish one draft with the polisher agent.

1. Find the draft. If $ARGUMENTS names a file, a page or a draft, use it. Otherwise, use the latest draft for other people in this conversation. If you cannot tell which draft to use, ask the user and stop.
2. Collect the facts that the draft rests on: names, numbers, conditions and decisions from this conversation and from its sources.
3. Start the polisher agent once. Give it the draft and the facts, and ask it for a full check.
4. If the draft is a local file, write the final text to that file. Otherwise, show the full final text and wait for the user's go before you save or post it.
