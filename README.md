<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]
[![LinkedIn][linkedin-shield]][linkedin-url]

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#description">Description</a></li>
        <li><a href="#download-architecture">Download Architecture</a></li>
        <li><a href="#planned-features">Planned Features</a></li>
        <li><a href="#built-with">Built With</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
        <li><a href="#configuration">Configuration</a></li>
        <li><a href="#usage">Usage</a></li>
        <li><a href="#tests">Tests</a></li>
      </ul>
    </li>
    <li>
      <a href="#contributing">Contributing</a>
      <ul>
        <li><a href="#license">License</a></li>
        <li><a href="#contact">Contact</a></li>
      </ul>
    </li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->
<a id="about-the-project"></a>
# 📥 About The Project — Media Tools

<p align="center">
  <a href="https://media-tools.nabster.dev">
    <img src="public/screenshot.png" alt="Media Tools Screenshot" width="100%" />
  </a>
</p>

<a id="description"></a>
### ℹ️ Description

**Media Tools** is a fast, account-free web application for analyzing and downloading public social media content from **YouTube**, **TikTok**, **Twitter/X**, and **Instagram**. Built with **Nuxt 4**, **Vue 3**, **TypeScript**, and **Tailwind CSS**, it wraps **yt-dlp** and **FFmpeg** behind a rate-limited Nitro API that proxies downloads cleanly through short-lived stream tokens.

- 📥 **Multi-platform downloaders**: Dedicated views for `/downloader/youtube`, `/downloader/tiktok`, `/downloader/twitter`, and `/downloader/instagram` powered by a unified `yt-dlp` extraction layer.
- 🎛️ **Preview & format selection**: Analyzes public media links, surfaces metadata/previews, and lets users pick from available video or audio qualities before downloading.
- 🔒 **Tokenized server streaming & rate limiting**: Issues short-lived stream tokens (`GET /api/download/stream/[token]`) so external upstream URLs are never exposed directly, protected by configurable per-IP rate limiting and structured error logging.
- 🐳 **Self-contained Docker runtime**: Multi-stage Node 20 Alpine production image bundles Python, a dedicated `yt-dlp` virtual environment, and `ffmpeg` out of the box.
- 🧱 **Shared platform layer & CI/CD**: Extends `@nlabrazi/nuxt-layer` (Umami analytics for `media-tools.nabster.dev` and `GET /api/health`), `@nlabrazi/config-biome`, `@nlabrazi/config-vitest` (80% line coverage threshold), `@nlabrazi/config-playwright`, Jenkins CI (`nabster-ci` publishing `media-tools` to GHCR), and Renovate (`base` + `automerge`).

---

<a id="download-architecture"></a>
### ⚙️ Download Architecture

1. **Analyze (`POST /api/download/analyze`)**: Validates the submitted URL, enforces rate limiting (default 10 requests per 60 seconds), and runs `yt-dlp` to inspect metadata and available quality/format options.
2. **Prepare (`POST /api/download/start`)**: Validates the chosen format and issues a single-use, short-lived download stream token (`download-stream-tokens`).
3. **Stream (`GET /api/download/stream/[token]`)**: Streams the extracted media file directly through the Nuxt/Nitro server to the user's browser (with `ffmpeg` available in the container for muxing/processing).
4. **Health (`GET /api/health`)**: Standardized readiness endpoint provided by `@nlabrazi/nuxt-layer`.

---

<a id="planned-features"></a>
## 🚀 Planned Features

- 🎧 Expanded audio-only extraction presets and subtitle download options
- 🔗 Support for additional public video/media platforms as `yt-dlp` extractors evolve
- 📱 Continued mobile UX improvements and progressive download feedback

---

<a id="built-with"></a>
### 🏗️ Built With

* [![Nuxt][Nuxt.js]][Nuxt-url]
* [![Vue.js][Vue.js]][Vue-url]
* [![TypeScript][TypeScript.io]][TypeScript-url]
* [![Tailwind CSS][TailwindCSS.io]][TailwindCSS-url]
* [![FFmpeg][FFmpeg.io]][FFmpeg-url]
* [![Vitest][Vitest.io]][Vitest-url]
* [![Playwright][Playwright.io]][Playwright-url]
* [![Biome][Biome.io]][Biome-url]
* [![Docker][Docker.io]][Docker-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- GETTING STARTED -->
<a id="getting-started"></a>
# ✅ Getting Started

<a id="prerequisites"></a>
### 📋 Prerequisites

- **Node.js 20+** and **npm**
- **`yt-dlp`** and **`ffmpeg`** available on `PATH` for local execution (preinstalled inside the Docker images)
- Optional: **Docker & Docker Compose** (with BuildKit secret access to `~/.npmrc` for `@nlabrazi/*` GitHub Packages)

<a id="installation"></a>
### 💻 Installation

```bash
# Clone the repository
git clone https://github.com/nlabrazi/media-tools.git
cd media-tools

# Install dependencies
npm ci
```

<a id="configuration"></a>
### 🧩 Configuration

Copy `.env.example` to `.env` to customize `yt-dlp` behavior:

```bash
cp .env.example .env
```

| Variable | Default | Description |
| :--- | :--- | :--- |
| `NUXT_DOWNLOAD_YT_DLP_PATH` | `yt-dlp` | Path to the `yt-dlp` executable |
| `NUXT_DOWNLOAD_YT_DLP_TIMEOUT_MS` | `30000` | Maximum extraction timeout in milliseconds |
| `NUXT_DOWNLOAD_YT_DLP_JS_RUNTIME` | `node:/usr/local/bin/node` | JavaScript runtime passed to `yt-dlp` |
| `NUXT_DOWNLOAD_YT_DLP_COOKIES_PATH` | *(empty)* | Optional path to a Netscape-format cookies file (mounted as a secret in production when YouTube enforces anti-bot verification — never commit cookie files to Git) |

<a id="usage"></a>
### ▶️ Usage

```bash
# Start the Nuxt 4 development server (http://localhost:3000)
npm run dev

# Build and preview the production server
npm run build
npm run preview

# Or start the development container with hot reload (Dockerfile target dev + ~/.npmrc secret)
docker compose up --build
```

<a id="tests"></a>
### 🧪 Tests

```bash
# Lint & format check (Biome) and TypeScript typecheck
npm run check
npm run typecheck

# Run unit tests (Vitest)
npm test

# Run unit tests with coverage (80% line coverage threshold)
npm run test:coverage

# Run Playwright E2E tests
npm run test:e2e
```

#### Security scanning (`trivy-secret.yaml`)

Jenkins CI runs Gitleaks, Trivy (`fs` & `image`), and Semgrep via `nabster-ci`. The repository includes [`trivy-secret.yaml`](trivy-secret.yaml) (auto-loaded by Trivy) with a narrow allow-rule scoped strictly to `yt_dlp/extractor/shahid.py` inside the third-party `yt-dlp` package installed in the Docker image, which upstream ships with a hardcoded public client key. All other files in the repository and container image remain fully scanned for secrets.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTRIBUTING -->
<a id="contributing"></a>
# 🙌 Contributing

Contributions are welcome! Whether it is improving extractor reliability, hardening validation/rate limits, or expanding tests, every contribution helps.

To contribute:
1. 🍴 Fork the repository
2. 🔧 Create a feature branch (`git checkout -b feat/my-feature`)
3. 💬 Commit your changes (`git commit -m "feat: add my feature"`)
4. 🚀 Push your branch (`git push origin feat/my-feature`)
5. 📨 Open a Pull Request

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- LICENSE -->
<a id="license"></a>
### 📄 License

Distributed under the **MIT License**. See [LICENSE](LICENSE) for full details.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTACT -->
<a id="contact"></a>
### 📬 Contact

- 💼 [LinkedIn][linkedin-url]
- 🌐 [Portfolio](https://www.nabster.dev/)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
[contributors-shield]: https://img.shields.io/github/contributors/nlabrazi/media-tools.svg?style=for-the-badge
[contributors-url]: https://github.com/nlabrazi/media-tools/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/nlabrazi/media-tools.svg?style=for-the-badge
[forks-url]: https://github.com/nlabrazi/media-tools/network/members
[stars-shield]: https://img.shields.io/github/stars/nlabrazi/media-tools.svg?style=for-the-badge
[stars-url]: https://github.com/nlabrazi/media-tools/stargazers
[issues-shield]: https://img.shields.io/github/issues/nlabrazi/media-tools.svg?style=for-the-badge
[issues-url]: https://github.com/nlabrazi/media-tools/issues
[license-shield]: https://img.shields.io/badge/license-MIT-green?style=for-the-badge
[license-url]: LICENSE
[linkedin-shield]: https://img.shields.io/badge/-LinkedIn-black.svg?style=for-the-badge&logo=linkedin&colorB=555
[linkedin-url]: https://www.linkedin.com/in/nabil-labrazi/
[Nuxt.js]: https://img.shields.io/badge/Nuxt_4-00DC82?style=for-the-badge&logo=nuxtdotjs&logoColor=white
[Nuxt-url]: https://nuxt.com/
[Vue.js]: https://img.shields.io/badge/Vue_3-4FC08D?style=for-the-badge&logo=vuedotjs&logoColor=white
[Vue-url]: https://vuejs.org/
[TypeScript.io]: https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white
[TypeScript-url]: https://www.typescriptlang.org/
[TailwindCSS.io]: https://img.shields.io/badge/Tailwind_CSS-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white
[TailwindCSS-url]: https://tailwindcss.com/
[FFmpeg.io]: https://img.shields.io/badge/FFmpeg-007808?style=for-the-badge&logo=ffmpeg&logoColor=white
[FFmpeg-url]: https://ffmpeg.org/
[Vitest.io]: https://img.shields.io/badge/Vitest-6E9F18?style=for-the-badge&logo=vitest&logoColor=white
[Vitest-url]: https://vitest.dev/
[Playwright.io]: https://img.shields.io/badge/Playwright-2EAD33?style=for-the-badge&logo=playwright&logoColor=white
[Playwright-url]: https://playwright.dev/
[Biome.io]: https://img.shields.io/badge/Biome-60A5FA?style=for-the-badge&logo=biome&logoColor=white
[Biome-url]: https://biomejs.dev/
[Docker.io]: https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white
[Docker-url]: https://www.docker.com/
