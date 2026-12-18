<div align="center">

# Raff · رف

**Everything you want to play and watch, in one place.**

A personal backlog app with a separate space for games, movies and more.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3FCF8E?style=for-the-badge&logo=supabase&logoColor=white)
![Status](https://img.shields.io/badge/status-work_in_progress-673AB7?style=for-the-badge)

</div>

---

## About

Raff keeps your backlog organized without mixing everything into one long list. Games, movies and any category you add later each live in their own space, with their own statuses, search and **Up next** pick.

It is built in English and Arabic (RTL) with a dark-only design.

## Screenshots

<div align="center">

| Splash | Login | Sign up | Home |
|:---:|:---:|:---:|:---:|
| <img src="assets/screenshots/splash.png" width="180"/> | <img src="assets/screenshots/login.png" width="180"/> | <img src="assets/screenshots/signup.png" width="180"/> | <img src="assets/screenshots/home.png" width="180"/> |

</div>

## Features

- Sign up, log in and reset your password with Supabase Auth
- Separate spaces for each category: **Games**, **Movies** and more
- Statuses per category: Backlog, In progress, Finished, Dropped
- Ratings, notes and an **Up next** pin
- English and Arabic, with full right-to-left support
- Dark theme with a deep purple identity

## Tech stack

| Area | Tools |
|---|---|
| Framework | Flutter, Dart |
| Backend | Supabase (Auth, Postgres, Row Level Security) |
| State management | flutter_bloc (Cubit) |
| Dependency injection | get_it |
| Models | freezed, json_serializable |
| Error handling | dartz (`Either`) |
| UI | flutter_screenutil, google_fonts, flutter_svg |
| Localization | Flutter l10n (English, Arabic) |

## Project structure

```text
lib/
├── core/
│   ├── extensions/
│   ├── network/
│   ├── routers/
│   ├── services/
│   ├── shared/        # widgets and models used by several features
│   ├── theme/
│   └── utils/
├── features/
│   └── auth/
│       ├── data/
│       └── presentation/
├── generated/         # l10n
├── l10n/
└── main.dart
```

## Author

**Khaled** · [@khaled-gamal-k](https://github.com/khaled-gamal-k)
