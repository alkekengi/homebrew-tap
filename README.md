# alkekengi apps

Small, free and open source apps for the Mac. Pick one, copy its line into the Terminal, and [Homebrew](https://brew.sh) installs it.

| | App | Needs | Install |
|---|---|---|---|
| <img src="icons/duolight.svg" width="56" alt=""> | **[DuoLight](https://github.com/alkekengi/duolight)**<br>Dark mode for one app, light mode for the rest. | macOS 14 | `brew install --cask alkekengi/tap/duolight` |
| <img src="icons/linjal.svg" width="56" alt=""> | **[Linjal](https://github.com/alkekengi/linjal)**<br>Rulers and guides on top of any Mac app. | macOS 13 | `brew install --cask alkekengi/tap/linjal` |

All of them need a Mac with Apple silicon.

> [!IMPORTANT]
> Our apps are not notarized by Apple, so macOS blocks each one the first time. Open it once, then choose **Open Anyway** in **System Settings → Privacy & Security**. Homebrew reminds you after the installation, and tells you if the app needs anything else.

## Update or remove an app

Once an app is installed, its short name is enough. For DuoLight:

```bash
brew upgrade --cask duolight
```

```bash
brew uninstall --cask duolight
```

To remove its settings too, add `--zap`:

```bash
brew uninstall --zap --cask duolight
```

## What is this repository?

| Word | Meaning |
|---|---|
| **Homebrew** | The program that installs and updates apps from the Terminal, with the command `brew`. |
| **Tap** | A list of apps for Homebrew. This repository is ours. It is called `homebrew-tap`, and Homebrew shortens it to `alkekengi/tap`. |
| **Cask** | The recipe of one app: where to download it, which file to expect and what to tell you afterwards. They are in [`Casks`](Casks). |

There are no apps in here. Each recipe downloads the app from the releases of its own repository, and Homebrew refuses a file that is not exactly the one we published.

**Use the full name the first time**, as in the table. Homebrew does not trust lists from outside until you say so, and the full name trusts that one app only.

## Something is wrong?

- **With an app:** open an issue in its repository. The names in the table take you there.
- **With the installation:** open an issue here, with what the Terminal says.

## For maintainers

After a new release of an app:

1. Put its version and the `sha256` of its zip in the recipe. `shasum -a 256 <file>.zip` prints it.
2. Check it with `brew style Casks/<app>.rb`.
3. Push only when the release is public. Before that, Homebrew cannot download it.

For a new app, add its recipe to `Casks`, its icon to `icons` and a row to the table.
