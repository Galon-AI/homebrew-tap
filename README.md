# Galon AI Homebrew tap

Homebrew formulae published by [Galon AI](https://galon.ai).

## Galon CLI

The `galon` command line for [Galon Cloud](https://galon.ai): your AI deploys for you, and so does your terminal.

```sh
brew install galon-ai/tap/galon
galon login
galon deploy ./dist
```

Or tap once, then install by name:

```sh
brew tap galon-ai/tap
brew install galon
```

The formula installs the standalone `galon` binary (no Python needed) for macOS
(Apple silicon and Intel) and Linux (arm64 and x64), with bash, zsh and fish completions.

Upgrade with `brew upgrade galon`. Check the install with `galon --version` and `galon doctor`.

Other ways to install: `pipx install galon`, `npm install -g @galon-ai/cli`, or the archives on the
[releases page](https://github.com/Galon-AI/galon-cli/releases).

- Source and issues: https://github.com/Galon-AI/galon-cli
- Documentation: https://galon.ai

## License

MIT, see [LICENSE](LICENSE).
