# Local Development Guide

This guide runs the theme directly from this repository against the bundled `exampleSite/`. It is intended for theme contributors; the npm scripts in `package.json` are for a theme installed at `themes/skygarden` in a separate Hugo site.

## Prerequisites

Install a current Node.js LTS release. Confirm it is available:

```sh
node --version
```

## Install Hugo with HVM

Install Go 1.24.4 or newer, then install HVM from source:

```sh
go install github.com/jmooring/hvm@latest
hvm gen alias zsh >> ~/.zshrc
exec zsh
```

Bash, fish, and PowerShell users should run `hvm gen alias <shell>` for their shell and follow its output to install and reload the alias; use `hvm gen alias --help` only to discover supported shell names. The alias lets `hugo` use this repository's `.hvm` pin.

## Install Dependencies

Clone the repository and install the locked JavaScript dependencies:

```sh
git clone https://github.com/skyth3r/sky-garden-hugo-theme.git
cd sky-garden-hugo-theme
make setup
```

## Run Locally

Start the CSS watcher in one terminal:

```sh
make css-watch
```

In a second terminal, start Hugo with `exampleSite/` as the site and this checkout as the theme:

```sh
make serve
```

Open the local URL reported by Hugo, normally `http://localhost:1313/`. Hugo reloads template and content changes; Tailwind rebuilds CSS changes. Stop either watcher with `Ctrl-C`.

## Verify a Production Build

Before submitting template or styling work, generate minified CSS and build the example site:

```sh
make build
```

Do not edit `static/css/main.css` directly; regenerate it from the Tailwind source.
