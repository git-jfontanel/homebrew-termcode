# termcode

**Your terminal and VS Code in the browser.**

Run a terminal and VS Code **inside browser tabs**, so a demo never needs a
re-share. Put your slides, the product and your tools in one browser window,
share that window once, and switch with ⌘1 to ⌘9. It works in any modern
browser: Chrome, Safari, Firefox, Edge or Arc.

- **Terminal**: [ttyd](https://github.com/tsl0922/ttyd) running your own shell, at http://localhost:7681
- **VS Code**: [code-server](https://github.com/coder/code-server), at http://localhost:8585

Both services listen on **localhost only**, so nobody else on your network can
reach them.

## Install

```sh
brew install git-jfontanel/termcode/termcode
brew install --cask font-symbols-only-nerd-font   # prompt icons, see below
```

This also installs `ttyd` and `code-server`. Update with `brew upgrade termcode`.

## Usage

```sh
termcode                          # start both in the background
termcode status                   # what's running, and where
termcode stop                     # stop both
termcode restart

termcode start vscode ~/my-repos  # open VS Code on a folder
termcode start terminal -p 9000   # custom port
termcode start terminal -f        # foreground, Ctrl+C to stop
termcode logs vscode              # follow the logs
```

Run `termcode --help` for every option. Logs are kept in `~/Library/Logs/termcode/`.

## Demo tips

- Share **the browser window**, not one tab, so switching tabs needs no re-share.
- Keep the same tab order every time (for example slides, product, terminal,
  VS Code) and switch with ⌘1 to ⌘4.
- ⚠️ **⌘W closes the browser tab**, not the terminal or editor pane. The browser also
  takes ⌘T and ⌘N. If you close a tab by mistake, reopen it with ⌘⇧T: the
  services keep running.
- Zoom in with ⌘+ before you share, so the text is readable for the audience.

## Prompt icons show as empty boxes

Terminals like Ghostty have Nerd Font icons built in. Browsers don't: they can
only use fonts installed on your Mac. Install the icon-only font:

```sh
brew install --cask font-symbols-only-nerd-font
```

Then reload the terminal tab. Your text font stays the same: the terminal
falls back to the symbols font only for icons. `termcode` warns you on start if
no Nerd Font is installed.

To use a different font, set the font list in your `~/.zshrc` and keep the symbols font in it:

```sh
export TERMCODE_FONT="Fira Code, Symbols Nerd Font Mono, monospace"
export TERMCODE_FONT_SIZE=16
```

**VS Code's built-in terminal** has its own setting, separate from desktop VS
Code. In code-server open Settings, search for `terminal.integrated.fontFamily`
and set it to:

```
Menlo, 'Symbols Nerd Font Mono'
```

## Security

- Both services bind to `127.0.0.1` and need no login. That's safe on your own
  Mac, but never change them to listen on other network addresses.
- The terminal refuses WebSocket connections from other websites
  (`--check-origin`), so a page you visit can't type into your shell.
- Stop the services when the demo ends: `termcode stop`.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `port 7681 is already in use` | Something else is on that port. `termcode status` names it, or use `-p`. |
| A service won't start | `termcode logs terminal` (or `vscode`) |
| An extension is missing in VS Code | code-server installs from [Open VSX](https://open-vsx.org), not Microsoft's store, so some extensions (such as Copilot) aren't available. |

## Releasing (maintainers)

This repo is both the tool and its Homebrew tap (taps must be named `homebrew-*`).

1. Bump `VERSION` in `bin/termcode`.
2. Tag and push: `git tag v1.0.1 && git push origin v1.0.1`
3. Get the checksum of the tag's source archive:
   ```sh
   curl -sL https://github.com/git-jfontanel/homebrew-termcode/archive/refs/tags/v1.0.1.tar.gz | shasum -a 256
   ```
4. Update `url` and `sha256` in `Formula/termcode.rb` and push to `main`.

To test unreleased changes: `brew install --HEAD git-jfontanel/termcode/termcode`.

> Homebrew formulas can't depend on casks, so the font is a separate install
> step (shown in `brew info termcode`).
