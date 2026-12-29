# homebrew-tap

Personal [Homebrew](https://brew.sh/) tap for software by Dave Pearson.

## Usage

Add this tap:

```sh
brew tap davep/tap
```

Install a formula or cask from this tap:

```sh
brew install davep/tap/<formula>
brew install --cask davep/tap/<cask>
```

Upgrade installed packages:

```sh
brew upgrade
```

Uninstall a package:

```sh
brew uninstall <formula>
brew uninstall --cask <cask>
```

## Contents

- `Formula/` contains Homebrew formulae.
- `Casks/` contains macOS application casks.

Definitions in this repository are updated by the release workflows of their respective projects.
