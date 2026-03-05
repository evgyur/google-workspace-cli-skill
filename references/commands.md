# /gws command recipes

## Health
```bash
gws --version
gws auth list
```

## Drive
```bash
gws drive files list --params '{"pageSize": 10}'
gws drive files list --params '{"q":"name contains \"invoice\"","pageSize": 20}'
```

## Gmail
```bash
gws gmail users messages list --params '{"userId":"me","q":"is:unread","maxResults": 20}'
gws gmail users messages get --params '{"userId":"me","id":"<MESSAGE_ID>","format":"metadata"}'
```

## Calendar
```bash
gws calendar events list --params '{"calendarId":"primary","singleEvents":true,"orderBy":"startTime","maxResults":10}'
```
