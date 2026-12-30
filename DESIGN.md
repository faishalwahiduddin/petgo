# Design System — PetGo

> Pointer kanonik (DS-5). Sumber kebenaran desain ada di [`docs/reference/design-system/`](./docs/reference/design-system/).

## Konteks produk

PetGo — Pet manager: profil hewan, jadwal perawatan (vaksin/cacing/flea/grooming), kunjungan vet, log harian, berat, dan dokumen lokal. **Tanpa backend, tanpa akun.** Offline-first.

## Ringkasan

- Material 3, tema terang + gelap.
- Token warna, tipografi, radius, dan motion: [`foundations.md`](./docs/reference/design-system/foundations.md) (dibaca dari `lib/core/theme/app_theme.dart` dan berkas token terkait).
- Komponen bersama dan aturan token: [`components.md`](./docs/reference/design-system/components.md).

Baca berkas ini dan direktori di atas sebelum mengubah apa pun yang tampil di layar. Jangan menyimpang tanpa persetujuan eksplisit; tandai kode yang bertentangan.

## Mobile Anti-Slop Rules & Iteration Log

Aturan kanonik (Dark + Light Mode, 5-layer + CX + Custom Duotone SVG): `../tools/canonical/design/mobile-rules.md`.

| Pass | Layer | Keputusan Visual yang Dikunci | Layar Terdampak | Bukti |
|---|---|---|---|---|
| 1 | Dekoratif | Hapus nested card / kartu putih di dark mode; maks 1 hero surface & 1 status pill pengecualian per layar | Semua tab | `contrast_audit` |
| 2 | Type Scale | Hierarki hero bold tabular, label section 11pt uppercase muted, tinggi kartu seragam (metadata di bawah judul) | Semua tab | `contrast_audit` |
| 3 | Font | Bundle lokal `PlusJakartaSans.ttf` offline-first (font Arab tetap untuk app Islami) | Global | `pubspec.yaml` |
| 4 | Ikon | Canonical duotone SVGs tersedia di `assets/icons/` (`action_share`, `action_trash`, `location_pin`, `qa_ritual`) | Global | `assets/icons/` |
| 5 | Warna | Active bottom nav icon kontras >=4.5:1 di Dark & Light; token tema saja, nol hue-on-hue text | Global | `contrast_all_screens_test` |
