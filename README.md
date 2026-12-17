# Entendre CLI for Homebrew

[![Homebrew tests](https://github.com/EntendreFinance/homebrew-tap/actions/workflows/homebrew.yml/badge.svg?branch=main)](https://github.com/EntendreFinance/homebrew-tap/actions/workflows/homebrew.yml)

Use the [Entendre CLI](https://entendre.ai/platform/cli/) to review transactions, check journal entries and run financial reports from your terminal.

## Install

```sh
brew install entendrefinance/tap/entendre
```

The [formula](Formula/entendre.rb) installs the stable CLI and shell completions for Bash, Zsh and Fish. You don't need Node.js, Bun or a separate `brew tap` step.

| System | Supported processors | For sign-in |
| --- | --- | --- |
| macOS | Apple Silicon and Intel | Access to Keychain |
| Linux with glibc | ARM64 and x86-64 | `libsecret` and an unlocked desktop keyring |

Verify the installation and explore the available commands.

```sh
entendre --version
entendre --help
```

<details>
<summary>Windows or a computer without Homebrew</summary>

On Windows, run this command in PowerShell.

```powershell
irm https://entendre.ai/install.ps1 | iex
```

On macOS or Linux without [Homebrew](https://brew.sh/), use the standalone installer.

```sh
curl -fsSL https://entendre.ai/install.sh | sh
```

Open a new terminal and run `entendre --version`. Use `entendre update` to upgrade a standalone installation.

</details>

## Check pending transactions with read-only access

Use an Entendre account with permission to view transactions. The `--read-only` flag prevents this profile from changing your books.

> **Already signed in?** A new login becomes your default. Run `entendre account list` and note your current default. If `first-read` is taken, use another label throughout this example.

```sh
entendre auth login --read-only --label first-read
```

Select your organization in the browser on the same computer. Approve read-only access, then verify the saved connection.

```sh
entendre --profile first-read auth status --verify
```

Check that the organization and access level are correct. Then list up to five pending transactions.

```sh
entendre --profile first-read transactions list --status pending --limit 5
```

An empty list means no transactions matched. If you see five rows, there may be more. Run `entendre transactions list --help` for filters and pagination. Add `--json` to the list command for structured output.

### Disconnect

Log out to remove the saved profile and revoke refresh access. Existing access tokens expire normally.

```sh
entendre --profile first-read auth logout
```

To restore your previous default, run `entendre --profile <label> account select` with its saved label.

## Manage the Homebrew installation

| Task | Command |
| --- | --- |
| Upgrade the CLI | `brew update && brew upgrade entendre` |
| Inspect the installed version and location | `brew info entendre` |
| Uninstall the CLI | `brew uninstall entendre` |
| Remove the tap after uninstalling | `brew untap entendrefinance/tap` |

Uninstalling the CLI keeps your saved profiles. [Log out](#disconnect) first to remove the example profile.

## Troubleshooting

- **Homebrew asks for trust.** Review the [formula](Formula/entendre.rb). If you trust it, run `brew trust --formula entendrefinance/tap/entendre` and retry the install. See [Homebrew's tap trust guide](https://docs.brew.sh/Tap-Trust).
- **The version looks wrong after an upgrade.** Run `type -a entendre` in Bash or Zsh. An older installation may come first on your `PATH`. Run `"$(brew --prefix)/bin/entendre" --version` to check the Homebrew copy directly.
- **The browser doesn't open.** Open the URL printed by the CLI on the same computer. If the request expires, repeat the login command with `--read-only`.
- **Linux can't save the login.** Check that `libsecret` is installed and your desktop keyring is unlocked. Then retry sign-in.

[Report an installation issue](https://github.com/EntendreFinance/homebrew-tap/issues/new) with your operating system, processor, Homebrew version and the step that failed. Issues are public. Omit login URLs, credentials, account details and financial data.

<details>
<summary>For maintainers</summary>

After publishing the versioned binaries and checksums, regenerate [the formula](Formula/entendre.rb) with `apps/cli/scripts/public/formula.ts` from the release commit. Review the version, download URLs and SHA-256 checksums.

The [Homebrew workflow](.github/workflows/homebrew.yml) tests installation, completions and removal on macOS and Linux for both processor families. After release, test the public formula with `brew test entendrefinance/tap/entendre`.

</details>
