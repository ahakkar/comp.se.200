# E-Commerce software testing

Document built with [Typst](https://typst.app) and the [`scholarly-tauthesis`](https://typst.app/universe/package/scholarly-tauthesis) template.

## Install Typst CLI

**Windows** (PowerShell):

```powershell
winget install --id Typst.Typst
```

Alternatively, if you have Rust & Cargo already installed:
```powershell
cargo install typst-cli
```

**Linux** (pick one):

```sh
sudo snap install typst          # Snap
brew install typst               # Homebrew
sudo pacman -S typst             # Arch
cargo install --locked typst-cli # any distro with Rust
```

Check it works: `typst --version`

## Use

```sh
typst compile main.typ   # build PDF
typst watch main.typ     # rebuild on save
```

For missing fonts you can use for example this which uses the bundled fonts at /doc/fonts
```sh
typst watch main.typ --font-path fonts
```

Replace `main.typ` with the project's entry file if it is named differently.
The first build needs internet to download the template package (cached afterwards).

## Start from scratch

```sh
typst init @preview/scholarly-tauthesis mythesis
cd mythesis
```

## Fonts

If the PDF shows font warnings and you want to use the fonts, install the missing fonts system-wide, or point Typst to a font folder:

```sh
typst compile main.typ --font-path ./fonts
```
