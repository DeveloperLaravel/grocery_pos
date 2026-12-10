# Grocery POS - Project Guide

## Project Overview
Flutter desktop POS application.
Target platform: Windows.
Language: Arabic.
Layout: RTL.
Currency: LYD (د.ل).
Font: Cairo.

## Architecture
- Clean Architecture.
- Feature-based organization.
- Flutter Bloc.
- Freezed.
- Injectable and GetIt.
- Drift database.
- Repository Pattern.
- fpdart for functional error handling.

## Database
- Database: grocery_pos.
- Never delete existing user data.
- Never use migrate:fresh or db:wipe.
- Use safe schema migrations.
- ProductStocks is the source of truth for stock quantities.
- Do not store stock quantities in Products.

## UI Design
- Primary: #087F5B
- Secondary: #2B8C83
- Accent: #D6A84F
- Background: #F5F8F6
- Material 3.
- Arabic RTL.
- Cairo typography.

## Development Rules
1. Inspect existing code before modifications.
2. Reuse existing implementations.
3. Avoid duplicate files and classes.
4. Register dependencies with Injectable.
5. Keep database operations inside the data layer.
6. Handle loading, success, empty and error states.
7. Run dart format and flutter analyze.
8. Preserve existing application functionality.