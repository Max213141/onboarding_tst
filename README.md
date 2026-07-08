# onboarding_test

Реализовано тестовое задание с заданной последовательностью экранов, стилизацией и сохранением состояния данных для последующего контроля при повторном запуске приложения.

Для навигации использован стандартный Navigator Flutter. При усложнении навигации, добавлении диплинков или guard логики можно перейти на go_router или auto_route.

Бизнес логика, связанная с приобретением подписки, вынесена в отдельный слой и реализована через Cubit. Для более масштабных фич в дальнейшем может быть целесообразно использовать полноценный BLoC.

Проект старается придерживаться принципов чистой архитектуры.

В своих проектах я обычно использую MVVM: при появлении взаимодействия с бэкендом в Model-слое будут размещены репозитории для работы с API-сервисами.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# onboarding_tst
