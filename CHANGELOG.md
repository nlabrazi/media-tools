# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [v1.3.0] - 2026-11-26

### Added

- Adopt @nlabrazi/nuxt-layer for Umami analytics and /api/health

## [v1.2.9] - 2026-11-24

### Changed

- Update dependencies including nuxt, vue, and devDependencies

## [v1.2.8] - 2026-11-23

### Changed

- Build and publish media-tools image to GHCR via standardNodePipeline

## [v1.2.7] - 2026-11-22

### Security

- Mount npmrc BuildKit secret for @nlabrazi GitHub Packages

## [v1.2.6] - 2026-11-19

### Changed

- Add coverage thresholds to vitest config
- Update dependencies including @nlabrazi/config-vitest and @types/node
- Add tests for download stream tokens and unsupported downloader service

## [v1.2.5] - 2026-11-18

### Changed

- Add coverage directory to gitignore and test:coverage script

## [v1.2.4] - 2026-11-15

### Changed

- Remove renovate PR notification stage
- Update dependencies and configuration files

## [v1.2.3] - 2026-11-13

### Changed

- Add playwright e2e testing setup and update dependencies

## [v1.2.2] - 2026-09-20

### Changed

- Update umami script source and data attribute quotes
- Add Jenkinsfile for CI pipeline

## [v1.2.1] - 2026-05-02

### Changed

- Add umami analytics script to nuxt.config.ts

## [v1.2.0] - 2026-05-02

### Added

- Add API logging for server errors and warnings

## [v1.1.0] - 2026-05-01

### Added

- Add support for Instagram, YouTube, TikTok and Twitter/X in yt-dlp backend

## [v1.0.0] - 2026-05-01

### Added

- Ajout du composant DownloaderPreview pour la prévisualisation de téléchargements
- Add Instagram downloader service and tests
- Add download utilities for file naming and mocking
- Ajout de la prise en charge des téléchargements YouTube et Instagram/TikTok
- Add vue-tsc and @volar packages to dependencies

### Changed

- Refactor file structure and rename files for better organization

## [v0.4.0] - 2026-05-01

### Added

- Implement downloader service registry and refactor download handlers to use it
- Add Docker support for development environment
- Add new composable for handling downloads and update DownloaderPage.vue
- Implement download analysis utilities and adjust types accordingly
- Add download analysis rate limit configuration and handler
- Add download format utilities and adjust QualitySelector component to use them
- Ajout de la fonction getDownloadErrorMessage pour gérer les erreurs lors du téléchargement
- Add rate limiting to download API
- Add support for more platforms in download mock response
- Add download validation and mock utils for better testing
- Add new features and improvements to media tools app

### Changed

- Refactoring of youtube downloader service and start post handler
- Renommer le point de terminaison /api/download en POST /api/download/analyze pour une analyse de téléchargement plus précise et répondre aux besoins du frontend
- Refactoring of download validation utilities

## [v0.3.0] - 2026-04-30

### Added

- Ajout de types pour téléchargement et nouvelle gestion des URLs

## [v0.1.0] - 2026-04-29

### Added

- Add new Dockerfile and updated existing files for media-tools project

### Changed

- First commit
