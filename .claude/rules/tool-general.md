# General tool usage

- Never guess or fabricate external resource names (Slack channels, PagerDuty services, etc.). Always verify via codebase search, the actual service, or asking the user
- Before claiming a Claude Code internal feature "doesn't exist", grep the installed binary to verify. Official docs may lag or intentionally omit features. Verify with `grep -ac NAME "$(readlink -f $(which claude))"`
- Before you edit a file, check with `ls -la` whether it is a symlink. If it is, edit the target path.
