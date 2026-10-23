# Pokédex

A responsive Pokédex mobile application built with Flutter, Riverpod, and PokéAPI v2. Designed with a feature-first architecture, local caching, and interactive gestures.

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

## Overview

Pokédex provides an encyclopedia interface for exploring Pokémon data. It fetches data dynamically from PokéAPI v2, utilizes local storage caching for low network overhead, and presents information through dynamic color themes matching each Pokémon's primary elemental type.

## Key Features

- Dynamic Catalog: Two-column grid view with primary type background color coding and cached official artwork.
- Comprehensive Search: Search by Pokémon name with hyphen tolerance or directly by Pokédex ID.
- Multi-Criteria Filtering: Filter by 18 elemental types (Fire, Water, Grass, Electric, etc.) and toggle favorite-only view.
- Sorting Modes: Sort by Pokédex Number, Name A to Z, and Name Z to A.
- Interactive Detail Drawer: Draggable bottom sheet with snap points, visual drag handle, and auto-expansion upon scrolling.
- Tabbed Information:
  - About: Species category, height, weight, and special abilities.
  - Base Stats: Visualized with linear progress bars against maximum values, including total stat calculations.
  - Evolution: Multi-stage and branching evolution chain mapping (including complex trees like Eevee) with trigger details.
- Persistent Favorites: Mark favorite Pokémon with an animated circular button, persisted across sessions via local storage.
- Offline Caching: Initial 2,000 entries are cached for 7 days via SharedPreferences to minimize redundant network requests.
- Jump to Top: Quick navigation button appearing dynamically when scrolling down the catalog.

## Architecture and Tech Stack

- Framework: Flutter (Dart 3.x)
- State Management: Riverpod (NotifierProvider, FutureProvider, and select-based rebuild optimizations)
- Networking: Dio with error mapping
- Code Generation: Freezed and json_serializable for immutable models and serialization
- Navigation: GoRouter with declarative URI routing and preview state passing
- Storage: SharedPreferences for favorites and catalog caching
- Image Handling: cached_network_image for memory and disk image caching

## Project Structure

```
lib/
├── core/
│   ├── network/          # Dio client, API endpoints, and error handling
│   ├── providers/        # Global providers (favorites)
│   ├── router/           # GoRouter configuration and route parameters
│   ├── theme/            # Type-based color mappings and app theme
│   ├── utils/            # Extension utilities
│   └── widgets/          # Shared widgets (badges, loaders, buttons)
├── features/
│   ├── poke_list/        # Catalog grid, filter bar, search, and list providers
│   └── poke_detail/      # Draggable drawer, about, stats, and evolution tabs
└── main.dart             # Application entry point with ProviderScope
```

## Getting Started

### Prerequisites

- Flutter SDK (>= 3.13.5)
- Dart SDK (>= 3.13.5 < 4.0.0)

### Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/your-username/pokedex.git
   cd pokedex
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Generate Freezed and JsonSerializable code (if modifying models):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. Run the application:
   ```bash
   flutter run
   ```

## Testing and Quality Verification

Run static code analysis:
```bash
flutter analyze
```

Run test suite:
```bash
flutter test
```

## Credits and Acknowledgements

- Data and media assets are provided by [PokéAPI](https://pokeapi.co/).
- Pokémon and Pokémon character names are trademarks of Nintendo, Creatures Inc., and Game Freak.

## License

This project is licensed under the MIT License.
