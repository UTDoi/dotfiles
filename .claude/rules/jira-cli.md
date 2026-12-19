# jira-cli gotchas

- Body (`-b`) is parsed as **Markdown**, not Jira wiki markup. Do NOT write `h2.`, `{code}`, etc. — they render literally
- Do NOT use fenced code blocks inside list items (they break). Use inline backticks instead
- Angle brackets (`map<string,string>`, etc.) are stripped as HTML outside backticks. Always wrap them in backticks
- `jira issue create/edit/comment add` hangs on stdin in non-interactive shells. Always append `< /dev/null`
- When updating body with `jira issue edit`, pipe via stdin without the `-b` flag. `-b -` corrupts the content
  ```bash
  cat <<'BODY' | jira issue edit CGT-XXXX --no-input < /dev/null
  description content here
  BODY
  ```
- Do NOT include `ORDER BY` in JQL passed via `-q`. jira-cli appends its own ordering, causing a 400 error. Use `--order-by <field> [--reverse]` flag instead
- Inline code with `\-` becomes `\\-` in ADF. Write regexes without the escape (e.g. `[a-z0-9-]`)
- Inline code that ends in `}` puts the `}` outside the code mark. Reword to avoid braces
- Inline code needs a space on both sides unless it starts a line. Next to full-width punctuation (`（`, `）`, `、`, `・`), it stays as literal `{{...}}` text, or one code mark spans to the next inline code. Write ``（ `x` ）``, not ``（`x`）``. After create/edit, check in `jira issue view --raw` that each code span has the `code` mark
- Nested lists keep only two levels: a third level (4-space indent) is flattened to the second. To edit a body, convert the current ADF (`jira issue view --raw`) back to Markdown, edit it, pipe it in, then view it again and compare
- `jira issue create -P <EPIC-KEY>` sets the epic as the parent of a Task
- `jira issue link A B Blocks` makes B "is blocked by" A
