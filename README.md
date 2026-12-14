# Homebrew tap for Agentdesktop

[Agentdesktop](https://github.com/agentdesktop-dev/agentdesktop) is an open-source
visibility and management layer for AI tools across a desktop fleet.

## Install

### macOS (desktop app, daemon, and CLI)

```sh
brew install --cask hguerrero/agentdesktop/agentdesktop
```

This installs the notarized upstream PKG: `agentdesktop.app`, the
`dev.agentdesktop.daemon` LaunchDaemon, and the `agentdesktop` command. The
installer asks for an administrator password.

### Linux without a desktop (RHEL 8, WSL, VDI)

```sh
brew install hguerrero/agentdesktop/agentdesktop-headless
```

This installs the statically linked headless binary as `agentdesktop`. Create
`~/.config/agentdesktop/config.yaml` first, then run the daemon with
`brew services start agentdesktop-headless`. See `brew info agentdesktop-headless`.

Or `brew tap hguerrero/agentdesktop` and then install by name, or use a `Brewfile`:

```ruby
tap "hguerrero/agentdesktop"
cask "agentdesktop"             # macOS
brew "agentdesktop-headless"    # Linux
```

## Updating

`.github/workflows/bump.yml` runs `brew bump` daily and opens a PR when upstream
publishes a new release. The PR runs `brew test-bot`
(`.github/workflows/tests.yml`), which audits the formulae and builds bottles.
The workflow opens the PR with a short-lived GitHub App token (`APP_CLIENT_ID`
and `APP_PRIVATE_KEY` repository secrets), because PRs opened with the default
`GITHUB_TOKEN` do not trigger workflows.

To bump by hand:

```sh
brew bump-cask-pr --version <version> hguerrero/agentdesktop/agentdesktop
brew bump-formula-pr --version <version> hguerrero/agentdesktop/agentdesktop-headless
```

To test a change locally before pushing:

```sh
brew install --build-from-source hguerrero/agentdesktop/agentdesktop-headless
brew test agentdesktop-headless
brew audit --strict hguerrero/agentdesktop/agentdesktop-headless
```

## Publishing

Review each bump PR and wait for its checks to pass. Then publish its bottles
with `brew pr-pull` (preferably with the reviewed commit SHA):

```sh
brew pr-pull --tap=hguerrero/agentdesktop --head-sha=<sha> <PR number>
```

or run the **brew pr-pull** workflow from the Actions tab with the PR number
and, optionally, the expected head SHA.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
