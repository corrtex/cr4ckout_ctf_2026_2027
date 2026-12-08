# Logs 0

**Category:** Forensics  
**Points:** 50  
**Author:** cortex

## Description

Put on your shades and trace the machines' initial footprint in Tank's intercepted data stream to answer the operator's questions and clear your first simulation.

## Connection

```
nc <host> 2000
```

## Files

Given to players:

- `web_access.log`

Author files (not given to players):

- `docker/ (Dockerfile, docker-compose.yml, launch.sh, quest.sh, ynetd)`
- `answers.md`
- `flag.txt`

## Solution

The service asks the questions one after another. It shows a format hint (`*` for every letter or digit) and allows 3 wrong attempts per question. Answers are not case-sensitive.

`web_access.log` has only 5 lines. One IP brute-forces the login, gets in, then opens the dashboard:

```
203.0.113.50 ... "POST /login.php?user=admin&pass=letmein2026 HTTP/1.1" 200 4500
203.0.113.50 ... "GET /admin_dashboard.php HTTP/1.1" 200 8900
```

| # | Question | Answer |
|---|----------|--------|
| 1 | IP of the attacker | `203.0.113.50` |
| 2 | Password used to log in (the one that returned 200) | `letmein2026` |
| 3 | File accessed after the login | `admin_dashboard.php` |

## Flag

```
cr4ckout{l0gz_0_w4s_34sy_r1ght???+/}
```
