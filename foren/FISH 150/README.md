# FISH

**Category:** Forensics  
**Points:** 150  
**Author:** cortex

## Description

Finance received an email this morning that looks like it came from the accounts team. Something about it doesn't add up. Open the attached email file and work out whether it's legitimate.

## Connection

```
nc <host> 2005
```

## Files

Given to players:

- `mail.eml`

Author files (not given to players):

- `docker/ (Dockerfile, docker-compose.yml, launch.sh, quest.sh, ynetd)`

## Tools

text editor / Thunderbird, unzip

## Solution

The service asks the questions one after another. It shows a format hint (`*` for every letter or digit) and allows 3 wrong attempts per question. Answers are not case-sensitive.

Open `mail.eml` in a text editor (or Thunderbird) and read the headers:

```
From: "Accounts Payab1e" <ap@acme-finance.test>        <- "1" instead of "l"
Reply-To: pay.verify@mail-ops.test                      <- replies go to another domain
Received: from mail-ops.test ([203.0.113.45]) ...       <- first (bottom) Received = real sender
Authentication-Results: ... spf=softfail ... dmarc=fail
```

The body gives the password of the attached zip: `acme-q4-7741`. Extract the attachment and open it:

```bash
python3 -c "import email;m=email.message_from_file(open('mail.eml'))
[open(p.get_filename(),'wb').write(p.get_payload(decode=True)) for p in m.walk() if p.get_filename()]"
unzip -P acme-q4-7741 Invoice_Q4_2026.zip
cat Invoice_Q4_2026.html
```

The HTML builds its link in JavaScript: `"https://" + "pay-" + "verify.te" + "st/view?id=4471"`.

| # | Question | Answer |
|---|----------|--------|
| 1 | Sender display name | `Accounts Payab1e` |
| 2 | IP that sent the message | `203.0.113.45` |
| 3 | Domain in the Reply-To | `mail-ops.test` |
| 4 | SPF result | `softfail` |
| 5 | Password of the attachment | `acme-q4-7741` |
| 6 | File inside the zip | `Invoice_Q4_2026.html` |
| 7 | Domain the link points to | `pay-verify.test` |

## Flag

```
cr4ckout{B3_4W4R3_0F_PH1SH1NG?!!}
```
