# myZimaApps

Personal ZimaOS v2-compatible Docker App Store for keeping self-hosted apps up to date, customized with personal defaults, and easily portable across ZimaOS reinstalls.

## Adding This Store to ZimaOS

Once the `Release Store` GitHub Action has published the `gh-pages` branch, add this store URL in ZimaOS App Store settings:

```text
https://cdn.jsdelivr.net/gh/tveshaj/myZimaApps@gh-pages/store.json
```

## Apps

| App | Version | Category | Architectures | Description | Source |
|---|---|---|---|---|---|
| [HolyArrs](Apps/HolyArrs) | `1.4.5` | Media | `amd64`, `arm64` | All-in-one self-hosted app for shows, movies, music, and downloads | [HolyArrs/HolyArrs](https://github.com/HolyArrs/HolyArrs) |
| [Antigravity 2.0](Apps/Antigravity) | `2.43.1` | Developer | `amd64`, `arm64` | Google Antigravity 2.0 Linux desktop streamed to your browser | [antigravity.google](https://antigravity.google) |
| [T3 Code](Apps/T3Code) | `0.33` | Developer | `amd64`, `arm64` | Native web control plane for local AI coding agents | [pingdotgg/t3code](https://github.com/pingdotgg/t3code) |

## Repository Structure

```text
myZimaApps/
├── Apps/
│   └── <AppName>/
│       ├── docker-compose.yml   # Standard Docker Compose + x-casaos metadata
│       ├── icon.svg             # App icon (or icon.png)
│       ├── thumbnail.png        # Optional store card thumbnail
│       └── screenshot-1.png     # Optional screenshots
├── store-config.json            # Store identity & metadata
├── supported-languages.json     # Supported locales (en_US)
└── .github/workflows/
    ├── validate.yml             # PR validation using IceWhaleTech/build-appstore-action
    └── release.yml              # Builds dist/ and publishes to gh-pages on push to main
```

## Adding an App

1. Create a folder under `Apps/<AppName>/`.
2. Add `docker-compose.yml` with a top-level `name`, `services`, and `x-casaos` block (`id`, `main`, `index`, `port_map`, `icon`, `title`, `category`, etc.).
3. Add `icon.svg` (or `icon.png`) and optional `thumbnail.png` / `screenshot-*.png`.
4. Commit and push to `main` — GitHub Actions automatically builds `dist/` and deploys to `gh-pages`.
