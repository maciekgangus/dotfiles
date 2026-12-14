# brave

OLED setup for Brave.

- `install.sh` (run by the root installer): light pages are darkened automatically.
  Takes effect after Brave is fully quit and started again. Re-run after Brave updates
  if its launcher changes.
- `oled-theme/`: pure black browser frame, tabs and toolbar. Load once by hand:
  `brave://extensions` -> Developer mode -> Load unpacked -> this folder.
  Remove it under `brave://settings/appearance` (Themes -> Reset to default).

Sites that are already dark keep their own dark grey. For true black on every page
an extension such as Dark Reader is needed (not installed).
