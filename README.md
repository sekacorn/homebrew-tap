# Homebrew tap for Cornwall

This tap installs [Cornwall](https://github.com/sekacorn/Cornwall), a portable network monitor.

## Install

Run this command:

```
brew install sekacorn/tap/cornwall
```

Then start Cornwall:

```
Cornwall
```

## Supported systems

- macOS on Apple silicon and Intel.
- Linux on 64-bit Intel or AMD. Cornwall needs the WebKitGTK 4.1 library of your system.

## Update

```
brew upgrade cornwall
```

Cornwall keeps its data in the data folder of your user account.
Thus, an update keeps your history and settings.

## Remove

```
brew uninstall cornwall
```

The data folder stays. To delete it too, see [Delete all data](https://github.com/sekacorn/Cornwall#delete-all-data).

## License

Apache License, Version 2.0. See [LICENSE](LICENSE).
