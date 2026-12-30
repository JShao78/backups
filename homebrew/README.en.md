# Homebrew package list

[简体中文](./README.md) | English

The [Brewfile](./Brewfile) enables 24 formulae and 6 casks by default. Homebrew resolves dependencies. Versions are unpinned.

After installing Homebrew, open this directory and comment out any packages you do not need. The first command checks for missing packages. The second installs them.

```sh
brew bundle check --no-upgrade
brew bundle install --no-upgrade
```

| Packages | Purpose |
|---|---|
| `git` `git-lfs` `gh` | Track changes, manage large files and work with GitHub. |
| `cmake` `gcc` | Generate build files and compile C and C++. |
| `maven` `node` | Build Java projects and run JavaScript, respectively. |
| `python@3.13` `python-tk@3.13` `python@3.14` | Two Python versions, with Tk for desktop interfaces on 3.13. |
| `ghc` `cabal-install` | Compile Haskell and manage project dependencies. |
| `powershell` `android-platform-tools` | Run PowerShell scripts and debug Android devices. |
| `ffmpeg` `quicklook-video` | Convert media and preview videos in Finder. |
| `graphviz` `pandoc` `poppler` | Draw graphs, convert documents and extract PDF content. |
| `hf` | Manage Hugging Face models and datasets. |
| `fastfetch` `macmon` `neohtop` | Inspect system details, chip load and process activity. |
| `smartmontools` `iperf3` | Check drive health and measure network throughput. |
| `samba` `wakeonlan` | Share files over SMB and wake devices on the LAN. |
| `ghostty` `cc-switch` `tinycast` | Terminal, AI coding tool configuration manager and app launcher. |

Seven entries are commented out at the end. Network and archive utilities are optional. Label Studio supports data annotation, Lyrimuse displays desktop lyrics, and WeChatTweak CLI manages WeChat extensions. Review these three third-party sources before use. The PowerShell formula already provides the shell, so skip the legacy cask.
