# tecmie/homebrew-tools

Homebrew tap for Tecmie command-line tools.

```sh
brew tap tecmie/tools
brew install <formula>
```

Formulae live in `Formula/`, each pointing at a tagged release tarball and its SHA-256.

## Private release assets (e.g. `studio`)

Some formulae (like `studio` from `koolamusic/harmony`) download release binaries from private GitHub repositories. Authenticate with `gh auth login` or export `HOMEBREW_GITHUB_API_TOKEN` with read access to the source repo before installing:

```sh
export HOMEBREW_GITHUB_API_TOKEN="$(gh auth token)"
brew tap tecmie/tools
brew install studio
```
