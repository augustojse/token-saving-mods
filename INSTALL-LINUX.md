# Install the token-saving mods on Linux (Ubuntu, Kubuntu)

Note: The Linux port passed shell tests and a syntax check. It has not run inside a live Claude Code session yet. Report problems from `~/.claude/mods-logs/`.

## What you need

- Ubuntu, Kubuntu, or another Debian-based system.
- Claude Code 2.1.287 or newer in the terminal, or 2.1.286 or newer in the desktop app.
- The native Claude Code install (`~/.local/bin/claude`). Run `claude doctor` to check.

## Helper programs

Each mod works without its helper. Without the helper, that part of the mod passes data through unchanged.

| Program | Package | Mod that uses it |
|---|---|---|
| ImageMagick (`magick` or `convert`) | `imagemagick` | `efficient-browser-use` shrinks screenshots |
| `pdftotext`, `pdfinfo` | `poppler-utils` | `input-router` reads PDFs |
| `wl-copy` (Wayland) | `wl-clipboard` | `handoff` copies the handoff |
| `xclip` (X11) | `xclip` | `handoff` copies the handoff |
| `xdg-open` | `xdg-utils` | `handoff`, `savings-proof`, `research-router` open files |
| `python3` | `python3` | `cache-clock` reads the cache length |

Note: Kubuntu uses Wayland by default. `xclip` cannot read the Wayland clipboard. Claude Code needs `wl-clipboard` for image paste.

## Steps

1. Get the repo. Clone it, or use the marketplace name `augustojse/token-saving-mods`.

2. Check what is missing. This changes nothing:

   ```bash
   scripts/linux-setup.sh --dry-run
   ```

3. Install the missing packages:

   ```bash
   scripts/linux-setup.sh
   ```

4. Open Claude Code. Add the marketplace:

   ```
   /plugin marketplace add augustojse/token-saving-mods
   ```

   To use a local copy, give the folder that holds `.claude-plugin`:

   ```
   /plugin marketplace add /home/<you>/token-saving-mods
   ```

5. Install the mods. Type each line:

   ```
   /plugin install input-router@token-saving-mods
   /plugin install effort-optimizer@token-saving-mods
   /plugin install model-router@token-saving-mods
   /plugin install cache-clock@token-saving-mods
   /plugin install handoff@token-saving-mods
   /plugin install research-router@token-saving-mods
   /plugin install efficient-browser-use@token-saving-mods
   /plugin install mods@token-saving-mods
   /plugin install savings-proof@token-saving-mods
   ```

6. Load them:

   ```
   /reload-plugins
   ```

7. Check them. Type `/mods`. The Mods pane shows each mod. Type `/savings` to see the saved tokens.

## Check one mod at a time

| Mod | Test | Result |
|---|---|---|
| `handoff` | Press Copy in the handoff pane. Paste into a text editor. | The text appears. If not, the pane says which package to install. |
| `efficient-browser-use` | Take a browser screenshot with Claude. Run `/savings`. | The screenshot row shows a smaller size. |
| `input-router` | Ask Claude to read a long file or a PDF. | Claude gets short notes and a path to the full file. |
| `savings-proof` | Press Open file on a row in `/savings`. | The file opens in the default app. |

## Optional: deny rules for secret files

Warning: This changes `~/.claude/settings.json`. The script makes a backup first.

```bash
scripts/linux-setup.sh --apply-settings
```

It adds deny rules for `~/.ssh`, `~/.aws`, `~/.gnupg` and `.env` files.

## If something goes wrong

- Image paste says "No image found": install `wl-clipboard` and `xclip`, then restart Claude Code.
- A screenshot stays full size: run `magick -version`. If the command is missing, install `imagemagick`.
- `handoff` says "no clipboard tool": install `wl-clipboard` (Wayland) or `xclip` (X11).
- A mod misbehaves: turn it off in `/mods`. The other mods keep working.
- Read the logs in `~/.claude/mods-logs/`.

## Safety note

Each mod hooks into tool results and can read your files and chats. Read the code before you install a pack from any source, and keep the version pinned.
