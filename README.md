# ARSENAL — CTF & Pentest Cheatsheet

A fast, offline, click-to-copy cheatsheet of the commands you keep googling mid-lab: **nmap, netcat, crypto, forensics, reverse engineering, pwn, OSINT** and privesc — all on one page.

Built for CTF players and the Czech security community, around the CTF competitions at **SPŠ Smíchov**.

![status](https://img.shields.io/badge/commands-90%2B-7ef7a6) ![offline](https://img.shields.io/badge/100%25-offline-7ef7a6) ![deps](https://img.shields.io/badge/dependencies-none-7ef7a6)

## Why

During CTF labs you spend half the time googling the same twenty commands: "nmap all ports", "bash reverse shell one-liner", "steghide extract syntax", "hashcat mode for NTLM". This puts them all in one searchable place. **Type, click, it's copied.**

## Features

- **Search across everything** — filter 90+ commands live by tool, technique or keyword.
- **Click = copy** — click any command card and it's in your clipboard, with a toast confirmation.
- **Category filters** — jump to Recon, Crypto, Forensics, RE, Pwn, OSINT or Workflow.
- **Reference tables** — encoding lookup + hash formats with the right `hashcat -m` mode.
- **Keyboard first** — press `/` to focus search, `Esc` to clear.
- **100% offline & private** — one static HTML file, no build step, no dependencies, no tracking, no network calls.
- Dark, minimal design with a scramble/reveal hero and pop-in "field intel" tips.

## Categories

| # | Category | Covers |
|---|----------|--------|
| 001 | Recon & Networking | nmap, netcat/socat, DNS enum, web content discovery, Wireshark/tshark |
| 002 | Cryptography | encodings, classical ciphers, XOR, hashes (John/hashcat), RSA, CyberChef |
| 003 | Forensics | file/strings/exiftool, binwalk, steghide/zsteg, Volatility 3 |
| 004 | Reverse Engineering | file/strings/objdump, radare2, Ghidra, UPX, pyc |
| 005 | Binary Exploitation | checksec, cyclic offset, ROP, one_gadget, pwntools skeleton |
| 006 | OSINT | Google dorks, crt.sh, sherlock, holehe, theHarvester, EXIF/GPS |
| 007 | Shells, Privesc & Workflow | reverse shells, TTY upgrade, linPEAS/GTFOBins, file transfer |

## Usage

Just open `index.html` in any browser. That's it — no server, no install.

### Deploy on GitHub Pages (free public URL)

1. Push this repo to GitHub.
2. **Settings → Pages → Source: `main` / root**.
3. Your cheatsheet goes live at `https://<username>.github.io/<repo>/`.

## Contributing

Missing a command you use every CTF? Add it — the whole dataset lives in a single JSON block near the bottom of `index.html`:

```json
{
  "name": "Short label",
  "cmd": "the exact command to copy",
  "desc": "one line on when to use it",
  "tags": ["tool", "technique"]
}
```

Add your entry to the right category group, keep commands accurate and copy-paste-ready, and open a PR.

## Ethics

These tools and techniques are for **authorized CTF challenges, your own labs, and systems you have explicit written permission to test**. Unauthorized access is illegal. Hack the box, not the world.

## License

MIT — see `LICENSE`. Fork it, remix it, ship it.
