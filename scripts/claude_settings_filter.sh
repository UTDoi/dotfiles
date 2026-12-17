#!/bin/bash -ue

# git filter for .claude/settings.json. Keep LOCAL_KEYS out of the repo and in the file on this machine:
# the repo is shared with machines that cannot use the plugins and marketplaces they name.
LOCAL_KEYS='["enabledPlugins", "extraKnownMarketplaces"]'
LOCAL_SETTINGS="$HOME/.local_claude_settings.json"

case "${1:-}" in
  clean)
    INPUT=$(cat)
    LOCAL=$(jq --argjson keys "$LOCAL_KEYS" 'with_entries(select(.key | IN($keys[])))' <<< "$INPUT")
    # Save LOCAL_KEYS so that smudge can add them back on checkout.
    # Skip when the file has none of them, so that a file without them does not erase what was saved.
    if [ "$LOCAL" != "{}" ]; then
      printf '%s\n' "$LOCAL" > "$LOCAL_SETTINGS"
    fi
    jq --argjson keys "$LOCAL_KEYS" 'with_entries(select(.key | IN($keys[]) | not))' <<< "$INPUT"
    ;;
  smudge)
    if [ -f "$LOCAL_SETTINGS" ]; then
      jq --slurpfile local "$LOCAL_SETTINGS" '. + $local[0]'
    else
      cat
    fi
    ;;
  *)
    echo "usage: $0 clean|smudge" >&2
    exit 1
    ;;
esac
