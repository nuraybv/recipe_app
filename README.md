# Recipe App

A Flutter mobile application that connects to a REST API and allows users to browse recipes and view detailed recipe information.

## Features

- Browse recipes from a REST API
- Recipe list screen
- Recipe detail screen
- Infinite scrolling / pagination
- Pull-to-refresh
- Loading states
- Error handling
- Retry button
- Empty state
- Cached network images
- JSON parsing with null safety
- Repository pattern
- Clean separation between UI, repository, and API service layers

## API

This application uses the DummyJSON Recipes API.

API documentation:

https://dummyjson.com/docs/recipes

Base URL:

https://dummyjson.com

## Technologies

- Flutter
- Dart
- Dio
- Cached Network Image
- REST API
- JSON

## Project Structure

```text
lib/
├── models/
│   └── recipe.dart
│
├── services/
│   └── api_service.dart
│
├── repositories/
│   └── recipe_repository.dart
│
├── screens/
│   ├── home_screen.dart
│   └── recipe_detail_screen.dart
│
├── widgets/
│   ├── recipe_card.dart
│   ├── loading_view.dart
│   └── error_view.dart
│
└── main.dart