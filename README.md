# Gestão Salão Landing

The landing page of Gestão Salão (`../gestao_salao`), an app that manages beauty salons: schedule,
clients, services, products, workers and invoices with a step-by-step history. A Flutter web app
in English, Portuguese, Spanish and French, for Firebase Hosting (no project set yet: run
`firebase use --add`).

`support_lib` and `feature_lib` must be cloned next to this folder.

## Running it

```bash
flutter pub get
cd packages/app_l10n && flutter gen-l10n && cd ../..
cd packages/app_assets && dart run scripts/generate_sources.dart && cd ../..

flutter run -d chrome --dart-define-from-file=debug.env             # this folder's texts
flutter build web --release --dart-define-from-file=release.env     # build/web, to publish
firebase deploy --only hosting                                      # after `firebase use --add`
```

| Key | What it does |
| --- | --- |
| `USES_LOCAL_FILES` | `true` shows only the files the page was built with. Keep it `true` until this repository is public on GitHub |
| `BASE_URL` | Where the latest files are read from: the root of this repository's `main` branch |
| `IS_PRODUCTION` | `true` in the published page |

## Changing the texts

- `github_files/landing/<language>.json`: the texts of the page.
- `github_files/releases.json`: the version, the author's link and the link for each platform.

They are bundled into the build, so a change is published with a new build and deploy. Once this
repository is public and `release.env` has `USES_LOCAL_FILES=false`, the page also reads them from
GitHub each time it opens (first the built copies, then GitHub's), so pushing to `main` changes it
without a deploy. Their paths and the branch name are then part of the published page: don't
rename them.

### Publishing a platform

Put its link in `github_files/releases.json`. A `url` of `null` shows "Coming soon"; `web` opens
in the browser, the others download.

```json
{ "platform": "web", "url": "https://..." }
```

`platform` is `web`, `android`, `ios`, `windows`, `macos` or `linux`.

### Texts

`icon` in `showcases` and `features`: `invoice`, `audit`, `salons`, `screens`, `languages`,
`dashboard`, `schedule`, `clients`, `services`, `products`, `workers` or `admin`. Any other shows
sparkles.

What the page says the app does must be true of the app today: it is in its first steps.

Buttons, messages and the schedule drawing in the hero are in `packages/app_l10n` instead.

### Adding a language

Add `github_files/landing/<language>.json` and
`packages/app_l10n/lib/src/l10n/intl_<language>.arb`, then run `flutter gen-l10n`.

## Icon

The app's scissors, copied from `../gestao_salao` (drawn by its `scripts/generate_icons.py`):
`icons/gestao_salao_1024.png`, and the web icons in `web/` and `icons/web/`.

## Checks

```bash
dart analyze    # with architecture_lints
flutter test
```
