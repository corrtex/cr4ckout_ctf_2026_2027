# Logs 3

**Category:** Forensics  
**Points:** 300  
**Author:** cortex

## Description

You made it to last one.

## Connection

```
nc <host> 2003
```

## Files

Given to players:

- `auth.log`

Author files (not given to players):

- `docker/ (Dockerfile, docker-compose.yml, launch.sh, quest.sh, ynetd)`
- `hint`
- `flag.txt`

## Solution

The service asks the questions one after another. It shows a format hint (`*` for every letter or digit) and allows 3 wrong attempts per question. Answers are not case-sensitive.

Everything is answered with `grep` on `auth.log`:

```bash
grep CRON auth.log | head -1                 # cron user + hostname
grep "Accepted password" auth.log            # successful login: user, IP, port
grep "Invalid user" auth.log | head -1       # brute-force IP + first username
grep "Failed password" auth.log | grep -v invalid   # the real account also tried
grep MaxStartups auth.log                    # [172.31.35.28]:22
```

| # | Question | Answer |
|---|----------|--------|
| 1 | Cron session user (uid=998) | `confluence` |
| 2 | Hostname shown in every line | `ip-172-31-35-28` |
| 3 | User whose password was accepted at 06:19:54 | `root` |
| 4 | Source IP of the root login | `203.101.190.9` |
| 5 | Source port of the root login | `42825` |
| 6 | External brute-force IP | `65.2.161.68` |
| 7 | First invalid username tried | `admin` |
| 8 | Real user also tried with failed passwords | `backup` |
| 9 | SSH port in the MaxStartups line | `22` |
| 10 | Month and day of the log | `March 6` |

## Flag

```
cr4ckout{Y0U_R34LLY_D|D_IT_G00D_J0B!!*}
```

## Note

The `hint` file has one hint per question, which can be released during the event.
