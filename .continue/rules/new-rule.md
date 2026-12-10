# Grocery POS - Development Rules

## Project Architecture
- Use Clean Architecture.
- Follow the existing project folder structure.
- Use Flutter Bloc for state management.
- Use Freezed for Events, States and Models.
- Use Injectable and GetIt for dependency injection.
- Use Drift for local database operations.
- Use Repository Pattern.
- Use fpdart Either for error handling where already adopted.

## Database Rules
- Never use migrate:fresh or db:wipe.
- Never delete existing tables or user data.
- Never remove existing columns without a migration plan.
- Use safe Drift migrations.
- ProductStocks is the source of truth for stock quantities.
- Do not store stock quantities directly in Products.

## Flutter UI
- Arabic language and RTL layout.
- Use Cairo font.
- Follow Material 3.
- Primary color: #087F5B.
- Secondary color: #2B8C83.
- Accent color: #D6A84F.
- Background: #F5F8F6.
- Support light and dark themes.
- Build reusable widgets.

## Coding Rules
- Inspect existing files before creating new ones.
- Never create duplicate classes or files.
- Do not bypass repositories by accessing DAOs from UI.
- Register all dependencies correctly.
- Handle Loading, Success, Empty and Error states.
- Do not use fake or hardcoded database data.
- Do not leave TODO or placeholder implementations.
- Preserve existing functionality.

## Before Finishing
- Run dart format.
- Run flutter analyze.
- Check Freezed and Injectable generation.
- Fix errors introduced by your changes.
- Report all modified and created files.