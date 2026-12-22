# Androeater

Androeater is an Android file manager for macOS with a built-in terminal. Connect your phone over USB to browse its storage, transfer files, and run Android shell commands.

## Features

- Browse folders, search the current folder, and show hidden files.
- Copy files and folders between Finder and your phone with drag and drop or the toolbar buttons.
- Create folders, rename items, and delete files and folders.
- Open a temporary copy of a file on your Mac.
- Run commands in an interactive Android shell.
- Choose between connected devices in the sidebar.

## Requirements

- A Mac with Apple Silicon and macOS 14 or later.
- An Android phone with USB debugging enabled and a USB cable that supports data transfer.
- Android Platform Tools. The local build can include adb as described below.

## Connect your phone

1. On Android, open **Settings → About phone** and tap **Build number** seven times. Enter your screen lock if prompted. Menu names may vary by manufacturer.
2. Open **Settings → System → Developer options** and enable **USB debugging**.
3. Connect your phone to your Mac with a data-capable USB cable and unlock it.
4. Approve the USB debugging request on your phone. Only authorize computers you trust.
5. Open Androeater and choose your device in the sidebar. Its shared storage opens at /sdcard.

If your phone does not appear, keep it unlocked, check for an authorization prompt, try another cable or port, and confirm USB debugging is enabled. Android restricts access to some system and app folders.

## Manage files

Double-click a folder to open it. Use the sidebar and navigation buttons to move between folders. Search filters the current folder. Use the hidden files checkbox to show names starting with a dot.

Drag files or folders from Finder into Androeater to copy them to the current folder. Drag items from Androeater to Finder to copy them to your Mac. The toolbar also lets you select files to send or a destination for downloads. If a destination item has the same name, rename one of the items before copying.

Use the folder button to create a folder. Select an item and press Return to rename it. Select items and use the trash button to delete them after confirmation. Deletion is permanent, including folder contents. Interrupted transfers can leave incomplete files.

Double-clicking a file opens a temporary copy on your Mac. Changes to the copy are not automatically sent back to the phone.

| Shortcut | Action |
| --- | --- |
| Return | Rename the selected item |
| Shift–Command–N | Create a folder |
| Command–Up Arrow | Go to the parent folder |
| Command–Down Arrow | Open the selected item |
| Command–R | Refresh the current folder |
| Command–Delete | Delete selected items after confirmation |

## Android terminal

Select **Terminal** in the toolbar to open an interactive shell on the selected device. Use the restart button to start a new session. Commands run with the permissions available to the Android shell user. After resizing the window, full-screen programs may need their terminal size set manually with the stty command.

## Build from source

Install Rust and Cargo, Apple's Command Line Tools, and [Android SDK Platform Tools](https://developer.android.com/tools/releases/platform-tools). On an Apple Silicon Mac, run from the project directory:

    cargo fetch --locked
    cargo test --locked
    ADB=/absolute/path/to/platform-tools/adb ./build.sh

The script creates ../Androeater.app and signs it locally. Keep NOTICE.txt from the Platform Tools archive next to adb. When rebuilding an existing app bundle that already contains adb, you can omit the ADB variable. The macOS tests use a temporary directory and a simulated ADB command.

## How it works

The Rust core runs ADB commands for device discovery, file operations, and the shell session. The interface uses SwiftUI and AppKit. The terminal uses xterm.js in a local WKWebView.
