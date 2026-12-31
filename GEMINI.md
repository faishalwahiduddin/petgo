# GEMINI.md

This file provides guidance to Gemini / Antigravity when working in this repository.

> **Full context lives in `AGENTS.md`** — read it before doing anything.

## Quick Commands
```bash
flutter test                                                # Run all tests
flutter analyze                                             # Seluruh app, sebelum rilis. Per perubahan: ./scripts/check-changed.sh (atau flutter analyze <path yang diubah>)
flutter build web --release                                 # Production web build
flutter build appbundle --release                           # Android App Bundle
```

## Key Notes
- **PetGo** — Personal Vehicle Garage & Maintenance Manager: kelola mobil dan motor, riwayat servis, ganti oli, konsumsi BBM, dan pengingat pajak STNK.
- Subdomain: https://petgo.faishal.id
- Application ID: `id.faishal.petgo`
- Clean architecture: MVVM + Riverpod + GoRouter (feature-first).
- Before committing run `flutter analyze <changed paths>` and `flutter test <related tests>`; the whole app only before a release.
- Respect fleet conventions from `../AGENTS.md`.
