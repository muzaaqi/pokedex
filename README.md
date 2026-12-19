# Pokédex

A responsive Pokédex mobile application built with Flutter, Riverpod, and PokéAPI v2. It solves slow repeated lookups with 7-day local caching, type-coded exploration, and interactive gesture-driven Pokémon details.

<p align="center">
  <a href="https://flutter.dev"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/Flutter-3.x.svg?logo=flutter&variant=secondary&size=sm&mode=dark" /><img src="https://shieldcn.dev/badge/Flutter-3.x.svg?logo=flutter&variant=secondary&size=sm&mode=light" alt="Flutter" /></picture></a>
  <a href="https://dart.dev"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/Dart-3.13%2B.svg?logo=dart&variant=secondary&size=sm&mode=dark" /><img src="https://shieldcn.dev/badge/Dart-3.13%2B.svg?logo=dart&variant=secondary&size=sm&mode=light" alt="Dart" /></picture></a>
  <a href="https://riverpod.dev"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/State-Riverpod.svg?variant=secondary&size=sm&mode=dark" /><img src="https://shieldcn.dev/badge/State-Riverpod.svg?variant=secondary&size=sm&mode=light" alt="Riverpod" /></picture></a>
  <a href="https://pokeapi.co"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/API-Pok%C3%A9API%20v2.svg?variant=secondary&size=sm&mode=dark" /><img src="https://shieldcn.dev/badge/API-Pok%C3%A9API%20v2.svg?variant=secondary&size=sm&mode=light" alt="PokéAPI v2" /></picture></a>
  <a href="#license"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/License-MIT.svg?variant=secondary&size=sm&mode=dark" /><img src="https://shieldcn.dev/badge/License-MIT.svg?variant=secondary&size=sm&mode=light" alt="License MIT" /></picture></a>
</p>

## Table of Contents

- [Screenshots](#screenshots)
- [Key Features](#key-features)
- [Tech Stack](#tech-stack)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Environment Configuration](#environment-configuration)
- [Running the Project](#running-the-project)
- [Directory Structure](#directory-structure)
- [Credits and Acknowledgements](#credits-and-acknowledgements)
- [Contributing](#contributing)
- [License](#license)

## Screenshots

<p align="center">
  <img src=".github/assets/list.png" width="22%" alt="Pokemon List" />
  <img src=".github/assets/search.png" width="22%" alt="Search" />
  <img src=".github/assets/filter.png" width="22%" alt="Filter by Type" />
  <img src=".github/assets/favorite.png" width="22%" alt="Favorites" />
</p>

<p align="center">
  <img src=".github/assets/detail.png" width="22%" alt="Detail Drawer" />
  <img src=".github/assets/stats.png" width="22%" alt="Base Stats" />
  <img src=".github/assets/evolution.png" width="22%" alt="Evolution Chain" />
</p>

## Key Features

- **Dynamic Catalog** — Two-column grid view with primary type background color coding and cached official artwork.
- **Comprehensive Search** — Search by Pokémon name (with hyphen tolerance) or directly by Pokédex ID.
- **Multi-Criteria Filtering & Sorting** — Filter by 18 elemental types or favorites, and sort by number or name (A–Z / Z–A).
- **Interactive Detail Drawer** — Draggable bottom sheet with snap points, drag handle, and auto-expansion on scroll.
- **Tabbed Information** — About (species, height, weight, abilities), Base Stats (progress bars and totals), and Evolution (multi-stage and branching chains such as Eevee).
- **Persistent Favorites & Offline Caching** — Animated favorites button and 7-day SharedPreferences cache for the initial 2,000 entries.
- **Jump to Top** — Dynamic quick-navigation button while scrolling down the catalog.

## Tech Stack

- **Framework / Language:** Flutter (Dart `>=3.13.5 <4.0.0`)
- **State Management:** Riverpod (`flutter_riverpod`)
- **Networking & Serialization:** Dio, Freezed, `json_serializable`
- **Navigation:** GoRouter
- **Storage & Images:** SharedPreferences, `cached_network_image`

## Prerequisites

- Flutter SDK (`>= 3.13.5`)
- Dart SDK (`>= 3.13.5 < 4.0.0`)
- Android Emulator, iOS Simulator, or a connected physical device

## Installation

```bash
git clone https://github.com/muzaaqi/pokedex.git
cd pokedex
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

## Environment Configuration

No `.env` file or API key is required. All data is fetched directly from the public [PokéAPI v2](https://pokeapi.co/).

## Running the Project

```bash
# Development
flutter run

# Static analysis & tests
flutter analyze
flutter test

# Production build (Android APK)
flutter build apk --release
```

## Directory Structure

```text
pokedex/
├── lib/
│   ├── core/
│   │   ├── network/          # Dio client, API endpoints, and error handling
│   │   ├── providers/        # Global providers (favorites)
│   │   ├── router/           # GoRouter configuration and route parameters
│   │   ├── theme/            # Type-based color mappings and app theme
│   │   ├── utils/            # Extension utilities
│   │   └── widgets/          # Shared widgets (badges, loaders, buttons)
│   ├── features/
│   │   ├── poke_list/        # Catalog grid, filter bar, search, and list providers
│   │   └── poke_detail/      # Draggable drawer, about, stats, and evolution tabs
│   └── main.dart             # Application entry point with ProviderScope
├── test/                     # Unit and widget tests
└── pubspec.yaml              # Dependencies and SDK constraints
```

## Credits and Acknowledgements

- Data and media assets are provided by [PokéAPI](https://pokeapi.co/).
- Pokémon and Pokémon character names are trademarks of Nintendo, Creatures Inc., and Game Freak.

## Contributing

1. Fork this repository.
2. Create a feature branch (`git checkout -b feat/feature-name`).
3. Commit your changes and open a Pull Request.

## License

This project is licensed under the MIT License.
