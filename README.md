<p align="center"><img src="icons/icon.svg" width="96" alt="" /></p>

<h1 align="center">Tidy T3</h1>

<p align="center">A tidier look for the T3 Code desktop app.</p>

<p align="center">
  <strong>Unofficial.</strong> Based on the <a href="https://github.com/pingdotgg/t3code">T3 Code source code</a>.<br />
  Not made, supported, or endorsed by T3 Tools, Inc.
</p>

![A new chat in front of a dotted planet](docs/new-chat.png)

Tidy changes how the app looks. The app itself, its server, your chats and your agents stay as they are, and you can go back to the standard look at any time.

## Install

You need a Mac with [T3 Code (Nightly)](https://t3.codes/download), updated to the latest version.

> A custom frontend runs with your desktop permissions: it can read your chats and run commands. Install it only if you trust this code. The builds are made in public by [this workflow](.github/workflows/build.yml).

1. Paste this into Terminal:

   ```sh
   curl -fsSL https://raw.githubusercontent.com/YasserDRIF/tidy-t3/main/install.sh | zsh
   ```

2. In T3 Code, choose **View → Use Custom Frontend…**, paste the folder the installer prints, and choose **Trust and Use**.

3. For the look in the pictures, open **Settings → Appearance** and pick **Horizon**.

There is nothing to compile. It downloads a finished build of about 80 MB.

| To | Do this |
| --- | --- |
| Go back to the standard look | **View → Restore Bundled Frontend** |
| Look for an update now | `~/.tidy-t3/update.sh` |
| Remove Tidy | `~/.tidy-t3/uninstall.sh` |

**Windows and Linux:** there is no installer yet, and it is not tested there. You can download `frontend.tar.gz` from the [release](https://github.com/YasserDRIF/tidy-t3/releases) that matches your T3 Code version, unpack it, and choose that folder.

## Updates

T3 Code Nightly updates often, and a frontend has to match the version of the app. So:

- Twice an hour, this repo looks for a new nightly. If there is one, it applies the changes, checks them, builds them and publishes the result.
- On your Mac, a small background job looks for the build that matches your app. It installs one only after checking the download, and T3 Code reloads by itself.
- If the changes don't fit a new nightly, you keep the build you have until they are fixed. If something looks broken in the meantime, use **View → Restore Bundled Frontend**.

## What's different

**Settings and Usage are pages.** They open beside your chats, with their button selected at the bottom of the sidebar.

![The settings page](docs/settings.png)

![The usage page](docs/usage.png)

**A calmer sidebar.** Chats are sorted under Drafts, Needs you, Pinned, Groups and Idle. Working, Snoozed and Settled stay at the bottom. Hover a chat to read its status in words.

**Machines.** CPU, memory and disk of every connected computer, at the bottom of the sidebar.

**A one-line message box** that grows as you type.

**Horizon,** a quiet black, white and gray theme, light or dark, plain or with a planet behind new chats.

**And more:**

- Comment on a part of a picture, PDF, video or HTML page
- Drag files, chats and links into your message
- Side chats open beside the chat
- One status pill above the message box, and earlier updates folded above the answer
- Usage left for each model in the model picker
- Plain words for shell commands, with a diff of the files they changed
- Moving dot marks for each kind of work, and pictures that load in small squares

## How it works

This repo has only the changes, not a copy of T3 Code.

| Folder | What is in it |
| --- | --- |
| [`patch`](patch) | The changes, and the T3 Code release they were made on |
| [`scripts`](scripts) | Applies the patch, puts Tidy's own name and icon in, checks and builds |
| [`install.sh`](install.sh), [`update.sh`](update.sh), [`uninstall.sh`](uninstall.sh) | What runs on your Mac |

To build it yourself, with [Vite+](https://viteplus.dev) installed:

```sh
scripts/prepare.sh "$(cat patch/BASE)" ~/tidy-src
scripts/build.sh ~/tidy-src ~/tidy-build
```

If something looks wrong, go back to the standard look first. If the problem is still there, report it to [T3 Code](https://github.com/pingdotgg/t3code/issues). If it is gone, [open an issue here](https://github.com/YasserDRIF/tidy-t3/issues).

## Credits and license

Many of the changes come from [Better T3](https://github.com/paolo-auletta/better-t3) by Paolo Auletta, which is worth a look on its own. All credits are in [NOTICE.md](NOTICE.md).

The code is under the [MIT License](LICENSE). It does not cover the T3 Code name and logos, which belong to T3 Tools, Inc.
