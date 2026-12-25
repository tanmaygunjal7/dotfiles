# dotfiles

Cross-platform development environment for Tanmay Gunjal. One repo, three operating systems, no secrets.

Built as Day 2 of a 12-day Git project streak: one meaningful commit a day, in public.

## What is inside

| Path | Purpose |
| --- | --- |
| `git/.gitconfig.example` | Git identity template, aliases, sane defaults |
| `shell/aliases.sh` | Shared Bash/Zsh aliases for Git, Python and navigation |
| `shell/.bashrc.example` | Minimal Bash entry point |
| `shell/.zshrc.example` | Minimal Zsh entry point |
| `powershell/Microsoft.PowerShell_profile.ps1.example` | PowerShell equivalents for Windows |
| `vscode/settings.json` | Editor settings: formatting, rulers, file handling |
| `vscode/extensions.json` | Recommended extensions for Python, C++, web and Git |
| `install.sh` | Safe installer for Linux/macOS. Dry-run by default |
| `install.ps1` | Safe installer for Windows. Dry-run by default |
| `scripts/check-secrets.sh` | Scans tracked files for common secret patterns before commit |

## Install

Nothing is copied unless you explicitly pass the apply flag. Existing files are backed up with a timestamp before anything is overwritten.

Linux / macOS:

```bash
./install.sh            # dry-run: show what would happen
./install.sh --apply    # copy files, with backups
```

Windows PowerShell:

```powershell
.\install.ps1           # dry-run: show what would happen
.\install.ps1 -Apply    # copy files, with backups
```

## First-time setup

1. Copy `git/.gitconfig.example` to `~/.gitconfig` and replace the name and email placeholders with your own. Never commit your real email if you do not want it public; a GitHub noreply address works well.
2. Source `shell/aliases.sh` from your shell profile, or let the installer wire it up.
3. Open VS Code and accept the recommended extensions prompt.

## Safety rules

- No tokens, passwords, private keys or `.env` files belong in this repo. The `.gitignore` blocks them, and `scripts/check-secrets.sh` double-checks before a commit.
- Templates use placeholders. Real identity and machine-specific paths stay on the machine, not in Git.
- The installer never deletes anything and always backs up before overwriting.

## Design principles

- Cross-platform first: the same aliases and Git habits on Windows, Linux and macOS.
- Small and readable: every line should be explainable in an interview.
- Conventional Commits: `feat:`, `fix:`, `docs:`, `chore:` so history stays scannable.
