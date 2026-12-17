# brave

OLED setup for the Brave UI. Web pages are left untouched: forced dark mode
(`WebContentsForceDark`) is deliberately not used, it breaks element visibility.

- `oled-theme/`: pure black browser frame, tabs and toolbar. Load once by hand:
  `brave://extensions` -> Developer mode -> Load unpacked -> this folder.
  Remove it under `brave://settings/appearance` (Themes -> Reset to default).
