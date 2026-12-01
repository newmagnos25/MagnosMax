# MagnosMax

Runs Xbox Series console titles on Windows PCs (D3D12), with DLSS / FSR support.

- Build: `cargo build --release -p magnosmax` (the program is `target\release\magnosmax.exe`).
- Settings and logs: `%LOCALAPPDATA%\magnosmax` (logs in `logs\`).
- Options: `MAGNOSMAX_<NAME>` in the environment or `--set MAGNOSMAX_<NAME>=<value>`
  on `magnosmax play` (the older `VICTORY_<NAME>` spelling is still read).

## License

GPL-3.0-or-later: see `LICENSE`. This program is free software; the source code is
distributed with it. Third-party notices kept in the source: AMD (texture formats)
and Valve (GFX10 opcode tables).
