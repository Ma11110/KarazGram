# NairoGram Branding Pack

This pack contains generated icon sizes based on the approved flaming paper-plane logo.

## Safe installation

1. Clone/open `Ma11110/NairoGram`.
2. Switch to the isolated branch:
   `git switch nairogram-branding`
3. Extract this ZIP into the repository root (so `NairoGram-Branding-Pack/` is at the top level).
4. Run:
   `bash NairoGram-Branding-Pack/install_nairogram_branding.sh`

The script checks all destination paths before writing, creates timestamped backups under
`.nairogram-branding-backup/`, and refuses to run unless the current branch is
`nairogram-branding`.

## Scope

Replaces the app's primary icon sets, default Ayu app icon, macOS default app SVG,
main logo images, and the repository's AyuGram project badge image. It deliberately
does not overwrite feature icons, emoji, stickers, Telegram's in-chat paper-plane
icons, or alternative themed app icons (Discord/Bard/Spotify/etc.).

After installation, inspect `git status --short`, build the app, and test the generated
Windows/macOS/Linux packages before committing.
