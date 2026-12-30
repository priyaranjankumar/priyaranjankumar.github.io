# 🚀 Dynamic Workspace Launcher

## How it works

The extension watches for new windows on GNOME Shell 47. The first time you launch an app, it moves the window to the next workspace and switches to it. If that workspace doesn’t exist yet, the extension creates it. Opening another window of the same app won’t trigger a second move.

## 🛠️ Installation

1. **Clone the repository:**
   ```sh
   git clone https://github.com/priyaranjankumar/dynamic-workspace-launcher.git
   ```
2. **Copy the files to your GNOME Shell extensions directory:**
   ```sh
   dest="$HOME/.local/share/gnome-shell/extensions/dynamic-workspace-launcher@ranjan"
   mkdir -p "$dest"
   cp dynamic-workspace-launcher/extension.js dynamic-workspace-launcher/metadata.json dynamic-workspace-launcher/stylesheet.css "$dest/"
   ```
3. **Restart GNOME Shell:**
   Log out and log back in.

## ✅ Usage

1. **Enable the extension:**
   In the Extensions app, turn on Dynamic Workspace Launcher.
2. **Try it out:** Open an application and check that it appears in its own workspace.

## 🐛 Contributing

Issues and pull requests are welcome on GitHub.
