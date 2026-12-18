# Spex0 F-Droid repo

An F-Droid repository with apps by [Spex0](https://github.com/Spex0), built and signed by the developer.

| App | What it does |
| --- | --- |
| [Genug](https://github.com/Spex0/genug) | Blocks Snapchat Spotlight and Stories, and nothing else |

## Add the repo

In **F-Droid**, **Droid-ify** or **Neo Store**, open this link on your phone (or scan the QR code on
[the repo page](https://spex0.github.io/fdroid/repo/)):

**https://spex0.github.io/fdroid/repo?fingerprint=F79053E7C2588CA89095D7C6498CD50479749B43887D6FA7D8F3309B7583D19C**

Or add it by hand: Settings → Repositories → **+**
- Address: `https://spex0.github.io/fdroid/repo`
- Fingerprint (SHA-256): `F79053E7C2588CA89095D7C6498CD50479749B43887D6FA7D8F3309B7583D19C`

Apps installed this way update like any other F-Droid app, and Play Protect doesn't block the install.

## Maintainer notes

`./update.sh` downloads the newest release APK of every app in `APPS`, regenerates and signs the index with
`fdroid update`, then commits and pushes. `config.yml` and `keystore.p12` hold the repo signing key and are
never committed (backup: private repo Spex0/genug-signing, folder `fdroid-repo/`).
