# ANALYZE_ME

**Category:** Forensics  
**Points:** 200  
**Author:** cortex

## Description

Here is the hash of a real ransomware. The answers are all public, so Google is allowed. The challenge is finding them and checking they match the hash.

## Connection

```
nc <host> 2006
```

## Files

Given to players:

- `hash.txt (MD5: 84c82835a5d21bbcf75a61706d8ab549)`

Author files (not given to players):

- `docker/ (Dockerfile, docker-compose.yml, launch.sh, quest.sh, ynetd)`

## Tools

VirusTotal / MalwareBazaar, MITRE ATT&CK

## Solution

The service asks the questions one after another. It shows a format hint (`*` for every letter or digit) and allows 3 wrong attempts per question. Answers are not case-sensitive.

Search the MD5 on a threat-intel platform such as **VirusTotal**, MalwareBazaar or Hybrid Analysis.
It is the well-known **WannaCry** sample.

- **Details** tab → SHA-256, and *Original Filename* in the PE version info (`diskpart.exe`).
- Family / type: from the detection labels (`WannaCry`, ransomware).
- Behaviour / public reports: encrypted files get the `.WNCRY` extension and the note `@Please_Read_Me@.txt`.
- MITRE ATT&CK: encrypting the victim's files = **T1486 Data Encrypted for Impact**.

| # | Question | Answer |
|---|----------|--------|
| 1 | SHA-256 | `ed01ebfbc9eb5bbea545af4d01bf5f1071661840480439c6e5babe8e080e41aa` |
| 2 | Malware family | `WannaCry` |
| 3 | Malware type | `Ransomware` |
| 4 | Original filename it claims | `diskpart.exe` |
| 5 | Extension added to encrypted files | `.WNCRY` |
| 6 | Ransom note file | `@Please_Read_Me@.txt` |
| 7 | MITRE ATT&CK technique | `T1486` |

## Flag

```
cr4ckout{g00d_J0B_l1ttl3_thr34t_4n4ly5t!!}
```
