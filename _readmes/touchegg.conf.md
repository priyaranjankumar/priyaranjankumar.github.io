# Introduction

Touchégg maps touchpad gestures to desktop actions on Linux. This configuration also includes pinch gestures for zooming in Chrome, Chromium and Firefox.

## Installation

Install Touchégg on Ubuntu.

```
  sudo add-apt-repository ppa:touchegg/stable
  sudo apt update
  sudo apt install touchegg
```

Enable the Touchégg service if the installer hasn’t already done so.

```
  sudo systemctl start touchegg
  sudo systemctl enable touchegg
```

## Configuration

Back up your current configuration before copying this file.

```
git clone https://github.com/priyaranjankumar/touchegg.conf.git
cd touchegg.conf
mkdir -p ~/.config/touchegg
cp -i touchegg.conf ~/.config/touchegg/
```

## Usage

Try a three-finger swipe to the left or right to tile the current window. If the new configuration hasn’t taken effect, restart your session.

## Gestures

| Gesture | Action |
| --- | --- |
| Swipe up with three fingers | Maximize or restore the current window |
| Swipe down with three fingers | Minimize the window |
| Swipe left or right with three fingers | Tile the window on that side |
| Swipe up or down with four fingers | Send the Super key |
| Swipe left or right with four fingers | Change desktops |
| Pinch in or out with two fingers | Zoom in or out in supported browsers |
| Pinch in with three fingers | Close the window |
| Pinch in with four fingers | Send Super+A |
| Pinch out with four fingers | Show the desktop |
| Tap with two fingers | Right-click |

## Contributing

Contributions to Touchégg are welcome! If you'd like to contribute code, documentation, or report issues, please visit the official GitHub repository.

## License

Touchégg is released under the GNU General Public License v3.0. For more details, see the LICENSE file in the repository.
