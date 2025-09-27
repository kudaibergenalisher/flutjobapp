# Smartr Job Board (Flutter)

Приложение на Flutter: главный экран приветствия, список вакансий с секциями и экран деталей по каждой вакансии.

## Быстрый старт

Требования:
- Flutter 3.x
- Dart 3.x

Команды:
```bash
flutter pub get
flutter run

Структура проекта: 
lib/
  main.dart               # Главный экран (приветствие, переход в список)
  second_page.dart        # Список вакансий (секции Designer/Android)
  job.dart                # Модель Job + enum JobStatus
  JobDetailsPage.dart     # Экран деталей вакансии
assets_media/
  ava.jpeg                # Аватар пользователя (в шапке второго экрана)
  company_c.webp          # Логотип компании для карточек
  profil.png              # Иллюстрация на главном экране


Ключевые экраны
lib/main.dart
Экран приветствия. Кнопка “Get Started” открывает SecondPage.
lib/second_page.dart
Список вакансий, сгруппированных по секциям (DESIGNER / ANDROID).
Карточка вакансии: статус в правом верхнем углу, зарплата в правом нижнем.
Тап по карточке открывает JobDetailsPage с конкретным Job.
lib/JobDetailsPage.dart
Детали вакансии: логотип/инициал, заголовок, компания.
Параметры: APPLY BEFORE, JOB NATURE, SALARY RANGE, JOB LOCATION.
Описание с See more/See less.
Список обязанностей (bullets).
Кнопка Apply Now.