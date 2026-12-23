# current/homebrew-tap

```sh
brew install --cask current/tap/wisp
```

Installs [Wisp](https://github.com/current/wisp) and links the `wisp` command.

Wisp is signed ad hoc and not notarized. The cask removes the quarantine flag
from `Wisp.app` after installing, so macOS opens it without the Open Anyway step.
If you would rather do that yourself, download the zip from the
[releases page](https://github.com/current/wisp/releases) instead.

```sh
brew install --cask current/tap/matter
```

Installs [Matter](https://github.com/current/matter), which then updates itself.

Matter is signed with its own certificate, not an Apple one, and not notarized.
Its cask removes the quarantine flag the same way. Uninstalling, even with
`--zap`, leaves your chats in `~/.antimatter`.
