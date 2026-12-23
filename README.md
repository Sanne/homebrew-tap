# Sanne's Homebrew Tap

Personal Homebrew tap for macOS tools.

## Available Formulas

### incus-spawn

CLI tool for managing isolated Incus-based development environments.

**Installation:**

```bash
brew tap Sanne/tap
brew install incus-spawn
```

Or in one command:

```bash
brew install Sanne/tap/incus-spawn
```

**Requirements:**
- Apple Silicon (arm64) Mac. Intel Macs are not supported since the first release on Quarkus 4
  (v0.4.2 and v0.5.0-dev.2 were the last with an Intel binary); the formulas declare
  `depends_on arch: :arm64`, so `brew install` refuses on an Intel Mac before downloading
- macOS 15 (Sequoia) or later: the release binaries are built for macOS 15 and checked for it
  before release, and the formula declares `depends_on macos: :sequoia`, so `brew install`
  refuses older versions

**Documentation:** https://github.com/Sanne/incus-spawn

---

## Maintaining This Tap

### Adding a New Formula

1. Create `Formula/<tool-name>.rb`
2. Test: `brew install --build-from-source Formula/<tool-name>.rb`
3. Commit and push

### Updating incus-spawn

The incus-spawn release workflow updates `Formula/incus-spawn.rb` (and `incus-spawn-dev.rb` for
`-dev` tags) automatically, including the `depends_on macos:` minimum; see
[docs/dev/HOMEBREW.md](https://github.com/Sanne/incus-spawn/blob/main/docs/dev/HOMEBREW.md). If that step
fails, update the formula by hand after the release, keeping the `depends_on macos:` line:

1. **Update version** in `Formula/incus-spawn.rb`: the `version` line, and the `v<version>` in each
   resource's `url`

2. **Look up the SHA256 hashes** of the five files the formula downloads, in the release's own sums:
   ```bash
   VERSION=X.Y.Z
   curl -fsSL https://github.com/Sanne/incus-spawn/releases/download/v${VERSION}/SHA256SUMS |
     grep -E ' (incus-spawn-macos-aarch64|isx-proxy-macos-aarch64|isx-vm-macos-aarch64|git-remote-isx|completions\.tar\.gz)$'
   ```

3. **Update all five SHA256 values** in the formula

4. **Test locally**:
   ```bash
   brew install --build-from-source Formula/incus-spawn.rb
   isx --version
   brew uninstall incus-spawn
   ```

5. **Commit and push**:
   ```bash
   git add Formula/incus-spawn.rb
   git commit -m "incus-spawn: update to v${VERSION}"
   git push
   ```

Users will get the update on their next `brew update && brew upgrade`.
