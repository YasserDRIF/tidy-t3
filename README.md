<p align="center"><img src="icons/icon.svg" width="96" alt="" /></p>

<h1 align="center">Tidy T3</h1>

<p align="center">A tidier look for the T3 Code desktop app.</p>

<p align="center">
  <strong>Unofficial.</strong> Based on the <a href="https://github.com/pingdotgg/t3code">T3 Code source code</a>.<br />
  Not made, supported, or endorsed by T3 Tools, Inc.
</p>

![A new chat in Tidy, in front of a dotted planet](docs/new-chat-after.png)

**[See before and after](#before-and-after)** or **[install it](#install)**.

Tidy changes how the app looks. The app itself, its server, your chats and your agents stay as they are, and you can go back to the standard look at any time.

## Before and after

Every pair shows the same sample chats in the same window size. "Before" is T3 Code Nightly with its own dark theme. "After" is Tidy with its Horizon theme. Click a picture to see it larger.

### The whole window

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/window-before.png" alt="T3 Code with a chat open" /></td>
<td width="50%" valign="top"><img src="docs/window-after.png" alt="The same chat in Tidy" /></td>
</tr>
</table>

### The sidebar

Before, chats are in one list. Now they are sorted under Needs you, Pinned, Groups and Idle, and every heading opens and closes. The title comes first, with the project and computer on one line below it. CPU, memory and disk of your computers are at the bottom.

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td align="center" valign="top"><img src="docs/sidebar-before.png" width="300" alt="One list of chats" /></td>
<td align="center" valign="top"><img src="docs/sidebar-after.png" width="300" alt="Chats sorted under headings, with the computer's CPU, memory and disk at the bottom" /></td>
</tr>
</table>

Hover a chat, and the popup now also says what it is doing or waiting for:

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/hover-before.png" alt="The popup shows project, computer, branch and model" /></td>
<td width="50%" valign="top"><img src="docs/hover-after.png" alt="The popup also says: Needs your approval" /></td>
</tr>
</table>

### What the agent did

Commands are shown in plain words. A file that was changed by a command counts as a changed file, and you can open its diff.

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/steps-before.png" alt="Raw shell commands" /></td>
<td width="50%" valign="top"><img src="docs/steps-after.png" alt="Searched for redirect, Read login.ts, Edited guard.ts, Ran npm test" /></td>
</tr>
</table>

### The message box

It is lower, and grows as you type. The folder and branch are always there.

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/message-before.png" alt="A tall message box" /></td>
<td width="50%" valign="top"><img src="docs/message-after.png" alt="A lower message box with folder and branch" /></td>
</tr>
</table>

While the agent works, a small pill says what it is doing right now:

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/running-before.png" alt="Only a stop button" /></td>
<td width="50%" valign="top"><img src="docs/running-after.png" alt="A pill that says: Running npm test, 2m 26s" /></td>
</tr>
</table>

### Usage left, next to each model

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/models-before.png" alt="A list of models" /></td>
<td width="50%" valign="top"><img src="docs/models-after.png" alt="The same list with 62% left next to each model" /></td>
</tr>
</table>

### Comment on a part of a picture

Mark a spot on a picture, PDF, video or HTML page, write what should change, and send it.

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/comment-before.png" alt="A picture beside the chat" /></td>
<td width="50%" valign="top"><img src="docs/comment-after.png" alt="A marked field with a comment: Hide this until there is a coupon" /></td>
</tr>
</table>

### Settings and Usage are pages

They used to cover the window. Now they open beside your chats, with their button selected at the bottom of the sidebar.

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/settings-before.png" alt="Settings in a window over the app" /></td>
<td width="50%" valign="top"><img src="docs/settings-after.png" alt="Settings as a page beside the chats" /></td>
</tr>
</table>

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/usage-before.png" alt="Usage in a window over the app" /></td>
<td width="50%" valign="top"><img src="docs/usage-after.png" alt="Usage as a page beside the chats" /></td>
</tr>
</table>

### A new chat

<table>
<tr><th width="50%">Before: T3 Code</th><th width="50%">After: Tidy</th></tr>
<tr>
<td width="50%" valign="top"><img src="docs/new-chat-before.png" alt="A new chat in T3 Code" /></td>
<td width="50%" valign="top"><img src="docs/new-chat-after.png" alt="A new chat in Tidy with a dotted planet" /></td>
</tr>
</table>

### Also new

- **Horizon,** a quiet black, white and gray theme, light or dark, plain or with the planet behind new chats
- Drag files, chats and links into your message
- Earlier updates fold away above the answer
- Moving dot marks for each kind of work, and pictures that load in small squares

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
