// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Minds App';

  @override
  String get allMinds => 'Все мысли';

  @override
  String get writeToDb => 'Записать мысль';

  @override
  String get addThought => 'Добавить мысль';

  @override
  String get editMind => 'Редактировать мысль';

  @override
  String get mind => 'Мысль';

  @override
  String get subjectLabel => 'Тема';

  @override
  String get addM => 'Добавить';

  @override
  String get save => 'Сохранить';

  @override
  String get cancel => 'Отмена';

  @override
  String get pleaseFill => 'Пожалуйста, заполните все поля.';

  @override
  String get mindAdded => 'Новая мысль добавлена!';

  @override
  String get noMind => 'Мысли пока не добавлены!';

  @override
  String get emailSubject => 'Отзыв / Предложение';

  @override
  String get emailBody =>
      'Здравствуйте,\n\nМне нужна помощь по следующей теме:';

  @override
  String get emailError => 'Не удалось открыть почтовое приложение';

  @override
  String get appTheme => 'Тема';

  @override
  String get changeLanguage => 'Язык';

  @override
  String get appRate => 'Оценить приложение';

  @override
  String get appAbout => 'О приложении';

  @override
  String get appAbout1 =>
      'Это приложение создано для сохранения мыслей пользователей.';

  @override
  String get editUsername => 'Редактировать имя';

  @override
  String get enterNewName => 'Введите имя';

  @override
  String get saveNewUsername => 'Сохранить имя';

  @override
  String get contactUs => 'Связаться с нами';
}
