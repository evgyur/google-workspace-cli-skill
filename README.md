# google-workspace-cli skill

OpenClaw skill for operating [googleworkspace/cli](https://github.com/googleworkspace/cli).

## Install gws

```bash
npm install -g @googleworkspace/cli
```

## Bootstrap auth

```bash
gws auth setup
gws auth login --scopes drive,gmail,calendar
```

## Agent-friendly examples

```bash
# Drive
gws drive files list --params '{"pageSize": 10}'

# Gmail unread
gws gmail users messages list --params '{"userId":"me","q":"is:unread","maxResults":20}'

# Calendar next events
gws calendar events list --params '{"calendarId":"primary","singleEvents":true,"orderBy":"startTime","maxResults":10}'
```

## Notes
- Project is pre-1.0; pin version if needed.
- Keep OAuth scopes minimal.
