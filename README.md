# Movies App Test Task

Flutter app for displaying top-rated movies with search, favorites, and theme switching.

## Figma Design
[View in Figma](https://www.figma.com/design/XSNZumcTH1JZ3hItkceABO/Flutter-test-screens?node-id=0-1&p=f&t=JgLI5n2WmSoZ1XUo-0)

## Features
- **Top Rated Movies**: Grid layout (2 columns) with posters, titles, ratings
- **Movie Details**: Full info with backdrop, poster, overview, release date
- **Search**: Separate screen with debounce (500ms, min 3 chars), results count
- **Favorites**: Local storage (shared_preferences), heart icons, toggle button
- **Theme Switching**: Light/Dark/System modes, persistent
- **Architecture**: Clean Architecture with Riverpod, GoRouter, Dio
- **API**: TMDB integration with cached images
- Set 'YOUR_TOKEN_HERE' in lib/core/constants/api_constants.dart

## Tech Stack
- **State Management**: Riverpod 2.5+
- **Navigation**: GoRouter 14+
- **HTTP**: Dio 5.4+
- **Storage**: shared_preferences
- **Images**: cached_network_image
- **JSON**: json_serializable + build_runner

## Setup & Run
1. Clone the repo:
   ```bash
   git clone https://github.com/<YOUR_USERNAME>/movie.git
   cd movie