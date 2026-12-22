// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appWindowTitle =>
      'Scolect - Отслеживание экранного времени и использования приложений';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => 'Продуктивное экранное время';

  @override
  String get sidebarTitle => 'Экранное время';

  @override
  String get sidebarSubtitle => 'Открытый исходный код';

  @override
  String get startupDataStoreWarningTitle =>
      'Не удалось загрузить данные об использовании';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'Scolect не удалось открыть хранилище данных, поэтому экранное время не записывается. Подробности сохранены в $path.';
  }

  @override
  String get trayShowWindow => 'Показать окно';

  @override
  String get trayStartFocusMode => 'Запустить режим фокусировки';

  @override
  String get trayStopFocusMode => 'Остановить режим фокусировки';

  @override
  String get trayReports => 'Отчёты';

  @override
  String get trayAlertsLimits => 'Оповещения и лимиты';

  @override
  String get trayApplications => 'Приложения';

  @override
  String get trayDisableNotifications => 'Отключить уведомления';

  @override
  String get trayEnableNotifications => 'Включить уведомления';

  @override
  String get trayVersionPrefix => 'Версия: ';

  @override
  String trayVersion(String version) {
    return 'Версия: $version';
  }

  @override
  String get trayExit => 'Выход';

  @override
  String get navOverview => 'Обзор';

  @override
  String get navApplications => 'Приложения';

  @override
  String get navAlertsLimits => 'Оповещения и лимиты';

  @override
  String get navReports => 'Отчёты';

  @override
  String get navFocusMode => 'Режим фокусировки';

  @override
  String get navBrowser => 'Браузер';

  @override
  String get navSettings => 'Настройки';

  @override
  String get navHelp => 'Помощь';

  @override
  String get navPrivate => 'Личное';

  @override
  String get helpTitle => 'Помощь';

  @override
  String get faqCategoryGeneral => 'Общие вопросы';

  @override
  String get faqCategoryApplications => 'Управление приложениями';

  @override
  String get faqCategoryReports => 'Аналитика использования и отчёты';

  @override
  String get faqCategoryAlerts => 'Оповещения и лимиты';

  @override
  String get faqCategoryFocusMode => 'Режим фокусировки и таймер Помодоро';

  @override
  String get faqCategorySettings => 'Настройки и персонализация';

  @override
  String get faqCategoryBrowser => 'Расширение для браузера';

  @override
  String get faqCategoryTroubleshooting => 'Устранение неполадок';

  @override
  String get faqGeneralQ1 => 'Как приложение отслеживает экранное время?';

  @override
  String get faqGeneralA1 =>
      'Приложение отслеживает использование вашего устройства в реальном времени, фиксируя время, проведённое в различных приложениях. Оно предоставляет полную информацию о ваших цифровых привычках, включая общее экранное время, продуктивное время и использование конкретных приложений.';

  @override
  String get faqGeneralQ2 => 'Что делает приложение \'Продуктивным\'?';

  @override
  String get faqGeneralA2 =>
      'Вы можете вручную отметить приложения как продуктивные в разделе \'Приложения\'. Продуктивные приложения учитываются в вашем показателе продуктивности, который рассчитывает процент экранного времени, потраченного на рабочие или полезные приложения.';

  @override
  String get faqGeneralQ3 => 'Насколько точно отслеживание экранного времени?';

  @override
  String get faqGeneralA3 =>
      'Приложение использует отслеживание на системном уровне для точного измерения использования вашего устройства. Оно фиксирует время активного использования каждого приложения с минимальным влиянием на батарею.';

  @override
  String get faqGeneralQ4 => 'Могу ли я настроить категоризацию приложений?';

  @override
  String get faqGeneralA4 =>
      'Конечно! Вы можете создавать пользовательские категории, назначать приложения определённым категориям и легко изменять эти назначения в разделе \'Приложения\'. Это помогает создавать более осмысленную аналитику использования.';

  @override
  String get faqGeneralQ5 =>
      'Какую информацию я могу получить из этого приложения?';

  @override
  String get faqGeneralA5 =>
      'Приложение предлагает комплексную аналитику, включая показатель продуктивности, паттерны использования по времени суток, детальное использование приложений, отслеживание сессий фокусировки и визуальную аналитику в виде графиков и диаграмм, чтобы помочь вам понять и улучшить ваши цифровые привычки.';

  @override
  String get faqGeneralQ6 => 'Какие языки поддерживаются и как сменить язык?';

  @override
  String get faqGeneralA6 =>
      'Язык можно изменить в разделе «Настройки» → «Общие» — там перечислены все доступные языки. Переводы создаются ИИ на основе английского текста, поэтому некоторые из них могут быть неточными. Если вы заметили ошибку, сообщите о ней кнопкой «Сообщить об ошибке» в настройках или создайте issue на GitHub. Мы будем рады вашему вкладу в переводы!';

  @override
  String get faqAppsQ1 => 'Как скрыть определённые приложения из отслеживания?';

  @override
  String get faqAppsA1 =>
      'В разделе \'Приложения\' вы можете переключить видимость приложений.';

  @override
  String get faqAppsQ2 => 'Можно ли искать и фильтровать приложения?';

  @override
  String get faqAppsA2 =>
      'Да, раздел Приложения включает функцию поиска и параметры фильтрации. Вы можете фильтровать приложения по категории, статусу продуктивности, статусу отслеживания и видимости.';

  @override
  String get faqAppsQ3 =>
      'Какие параметры редактирования доступны для приложений?';

  @override
  String get faqAppsA3 =>
      'Для каждого приложения вы можете редактировать: назначение категории, статус продуктивности, отслеживание использования, видимость в отчётах и устанавливать индивидуальные дневные лимиты времени.';

  @override
  String get faqAppsQ4 => 'Как определяются категории приложений?';

  @override
  String get faqAppsA4 =>
      'Начальные категории предлагаются системой, но вы имеете полный контроль для создания, изменения и назначения пользовательских категорий в соответствии с вашим рабочим процессом и предпочтениями.';

  @override
  String get faqAppsQ5 =>
      'Почему у приложения отображается очень маленькое время или ноль?';

  @override
  String get faqAppsA5 =>
      'Отслеживание начинается с момента, когда приложение впервые обнаружено на переднем плане. Если вы только что установили Scolect, история использования недоступна — записывается только время с этого момента. Очень малое время обычно означает, что вы ненадолго переключились на это приложение и сразу ушли из него.';

  @override
  String get faqReportsQ1 => 'Какие типы отчётов доступны?';

  @override
  String get faqReportsA1 =>
      'Отчёты включают: общее экранное время, продуктивное время, наиболее используемые приложения, сессии фокусировки, график дневного экранного времени, круговую диаграмму распределения по категориям, детальное использование приложений, недельные тренды использования и анализ паттернов использования по времени суток.';

  @override
  String get faqReportsQ2 =>
      'Насколько детальны отчёты об использовании приложений?';

  @override
  String get faqReportsA2 =>
      'Детальные отчёты об использовании приложений показывают: название приложения, категорию, общее время использования, статус продуктивности и предлагают раздел \'Действия\' с более глубокой аналитикой, такой как сводка использования, дневные лимиты, тренды использования и метрики продуктивности.';

  @override
  String get faqReportsQ3 =>
      'Можно ли анализировать тренды использования за период?';

  @override
  String get faqReportsA3 =>
      'Да! Приложение предоставляет сравнения по неделям, показывая графики использования за прошлые недели, среднее дневное использование, самые длинные сессии и недельные итоги, чтобы помочь вам отслеживать ваши цифровые привычки.';

  @override
  String get faqReportsQ4 => 'Что такое анализ \'Паттерна использования\'?';

  @override
  String get faqReportsA4 =>
      'Паттерн использования разбивает ваше экранное время на сегменты: утро, день, вечер и ночь. Это помогает понять, когда вы наиболее активно используете устройство, и определить потенциальные области для улучшения.';

  @override
  String get faqAlertsQ1 =>
      'Насколько детально можно настроить лимиты экранного времени?';

  @override
  String get faqAlertsA1 =>
      'Вы можете установить общие дневные лимиты экранного времени и индивидуальные лимиты для приложений. Лимиты можно настроить в часах и минутах с возможностью сброса или корректировки по мере необходимости.';

  @override
  String get faqAlertsQ2 => 'Какие параметры уведомлений доступны?';

  @override
  String get faqAlertsA2 =>
      'Приложение предлагает несколько типов уведомлений: системные оповещения при превышении экранного времени, частые оповещения с настраиваемыми интервалами (1, 5, 15, 30 или 60 минут) и переключатели для уведомлений режима фокусировки, экранного времени и конкретных приложений.';

  @override
  String get faqAlertsQ3 => 'Можно ли настроить оповещения о лимитах?';

  @override
  String get faqAlertsA3 =>
      'Да, вы можете настроить частоту оповещений, включить/отключить определённые типы оповещений и установить разные лимиты для общего экранного времени и отдельных приложений.';

  @override
  String get faqAlertsQ4 =>
      'Можно ли задать разные лимиты для разных приложений?';

  @override
  String get faqAlertsA4 =>
      'Да. В разделе «Приложения» откройте панель редактирования нужного приложения и задайте для него собственный дневной лимит. Лимиты также можно задавать прямо в разделе «Оповещения и лимиты». У каждого приложения свой независимый лимит и свой цикл сброса.';

  @override
  String get faqFocusQ1 => 'Какие типы режимов фокусировки доступны?';

  @override
  String get faqFocusA1 =>
      'Доступные режимы включают Глубокую работу (длительные сфокусированные сессии), Быстрые задачи (короткие рабочие интервалы) и Режим чтения. Каждый режим помогает эффективно структурировать ваше рабочее время и перерывы.';

  @override
  String get faqFocusQ2 => 'Насколько гибок таймер Помодоро?';

  @override
  String get faqFocusA2 =>
      'Таймер очень настраиваемый. Вы можете регулировать продолжительность работы, длину короткого перерыва и продолжительность длинного перерыва. Дополнительные опции включают автозапуск следующих сессий и настройки уведомлений.';

  @override
  String get faqFocusQ3 => 'Что показывает история режима фокусировки?';

  @override
  String get faqFocusA3 =>
      'История режима фокусировки отслеживает дневные сессии фокусировки, показывая количество сессий в день, график трендов, среднюю продолжительность сессии, общее время фокусировки и круговую диаграмму распределения времени между рабочими сессиями, короткими и длинными перерывами.';

  @override
  String get faqFocusQ4 => 'Можно ли отслеживать прогресс сессии фокусировки?';

  @override
  String get faqFocusA4 =>
      'Приложение имеет круговой интерфейс таймера с кнопками воспроизведения/паузы, перезагрузки и настроек. Вы можете легко отслеживать и управлять сессиями фокусировки с помощью интуитивного управления.';

  @override
  String get faqSettingsQ1 => 'Какие параметры настройки доступны?';

  @override
  String get faqSettingsA1 =>
      'Настройка включает выбор темы (Системная, Светлая, Тёмная), языковые настройки, поведение при запуске, комплексное управление уведомлениями и параметры управления данными, такие как очистка данных или сброс настроек.';

  @override
  String get faqSettingsQ2 => 'Как отправить отзыв или сообщить о проблеме?';

  @override
  String get faqSettingsA2 =>
      'В нижней части раздела Настройки вы найдёте кнопки для сообщения об ошибке, отправки отзыва или связи с поддержкой. Они перенаправят вас в соответствующие каналы поддержки.';

  @override
  String get faqSettingsQ3 => 'Что происходит при очистке данных?';

  @override
  String get faqSettingsA3 =>
      'Очистка данных сбросит всю вашу статистику использования, историю сессий фокусировки и пользовательские настройки. Это полезно для начала с чистого листа или устранения неполадок.';

  @override
  String get faqSettingsQ4 => 'Как сообщить об ошибке или отправить отзыв?';

  @override
  String get faqSettingsA4 =>
      'Прокрутите раздел «Настройки» до конца — там есть кнопки «Сообщить об ошибке», «Отправить отзыв» и «Связаться с поддержкой». Они открывают нужные ссылки в браузере. Также можно создать issue прямо в репозитории Scolect на GitHub.';

  @override
  String get faqBrowserQ1 => 'Что отслеживает расширение для браузера?';

  @override
  String get faqBrowserA1 =>
      'Расширение отслеживает домен каждого посещаемого вами сайта и время, проведённое на нём, включая количество посещений каждого домена за день. Все данные хранятся локально в хранилище вашего браузера — ничего не покидает ваше устройство.';

  @override
  String get faqBrowserQ2 =>
      'Что такое режимы расширения (Автономный, Только трекер, Гибридный)?';

  @override
  String get faqBrowserA2 =>
      'В автономном режиме расширение работает независимо, со своей панелью и без связи с приложением для компьютера. В режиме «Только трекер» данные об использовании браузера отправляются в настольное приложение Scolect и объединяются с отслеживанием обычных приложений, но панель расширения не используется. Гибридный режим делает и то и другое: у расширения есть собственная панель, а данные ещё и синхронизируются с настольным приложением.';

  @override
  String get faqBrowserQ3 =>
      'Как расширение подключается к настольному приложению?';

  @override
  String get faqBrowserA3 =>
      'Настольное приложение запускает локальный HTTP-сервер на порту 46000 (настраивается в «Настройках»). Когда расширение работает в режиме «Только трекер» или «Гибридный», оно периодически отправляет данные о вашем веб-сёрфинге на этот адрес. Оба приложения должны быть запущены на одном компьютере. Если настольное приложение закрыто, расширение продолжает отслеживать данные локально и синхронизирует их при следующем подключении.';

  @override
  String get faqBrowserQ4 => 'Почему сайт заблокирован?';

  @override
  String get faqBrowserA4 =>
      'Сайт блокируется, когда достигнут его дневной лимит времени и для этого лимита включена блокировка. Вы увидите страницу блокировки с обратным отсчётом до полуночи, когда лимит сбрасывается. Чтобы разблокировать сайт сразу, откройте «Оповещения и лимиты» в настольном приложении и увеличьте или удалите лимит для этого сайта либо отключите блокировку.';

  @override
  String get faqBrowserQ5 =>
      'Отслеживает ли расширение вкладки в режиме инкогнито / приватном режиме?';

  @override
  String get faqBrowserA5 =>
      'Нет. По умолчанию расширения Chrome не имеют доступа к вкладкам инкогнито. Если вы вручную разрешите расширению работать в режиме инкогнито в настройках расширений Chrome, оно будет отслеживать и эти вкладки, но по умолчанию это отключено ради защиты вашей конфиденциальности.';

  @override
  String get faqBrowserQ6 => 'Где посмотреть данные об использовании сайтов?';

  @override
  String get faqBrowserA6 =>
      'Откройте панель расширения: нажмите значок Scolect на панели инструментов браузера и выберите «Открыть панель» либо перейдите на главную страницу расширения. На вкладке «Сайты» показаны все отслеживаемые домены с проведённым временем, количеством посещений и графиком за 7 дней для каждого сайта. Эти данные можно также экспортировать в Excel.';

  @override
  String get faqTroubleQ1 => 'Данные не отображаются, ошибка открытия hive';

  @override
  String get faqTroubleA1 =>
      'Проблема известна, временное решение — очистить данные через настройки, и если это не помогает, перейдите в Документы и удалите следующие файлы, если они существуют — harman_screentime_app_usage_box.hive и harman_screentime_app_usage.lock, также рекомендуется обновить приложение до последней версии.';

  @override
  String get faqTroubleQ2 =>
      'Приложение открывается при каждом запуске, что делать?';

  @override
  String get faqTroubleA2 =>
      'Это известная проблема, которая возникает в Windows 10, временное решение — включить Запуск в свёрнутом виде в настройках, чтобы оно запускалось свёрнутым.';

  @override
  String get faqTroubleQ3 =>
      'Расширение для браузера не показывает данные о сайтах';

  @override
  String get faqTroubleA3 =>
      'Убедитесь, что после установки расширения вы посетили хотя бы один сайт — данных за период до установки нет. Проверьте, что у расширения есть необходимые разрешения (для учёта времени ему нужен доступ ко всем URL). Если панель открыта, но пуста, попробуйте закрыть и снова открыть вкладку панели. Если проблема не исчезла, удалите расширение и установите его заново.';

  @override
  String get faqTroubleQ4 =>
      'Расширение и настольное приложение не синхронизируются';

  @override
  String get faqTroubleA4 =>
      'Убедитесь, что настольное приложение запущено, а режим расширения — «Только трекер» или «Гибридный» (не «Автономный»). Проверьте номер порта в обоих местах: в «Настройках» настольного приложения и в настройках расширения должен быть указан один и тот же порт (по умолчанию 46000). Брандмауэр или антивирус могут блокировать локальные подключения — попробуйте временно отключить их для проверки. При активной синхронизации расширение показывает индикатор подключения.';

  @override
  String get usageAnalytics => 'Аналитика использования';

  @override
  String get last7Days => 'Последние 7 дней';

  @override
  String get lastMonth => 'Последний месяц';

  @override
  String get last3Months => 'Последние 3 месяца';

  @override
  String get lifetime => 'За всё время';

  @override
  String get custom => 'Пользовательский';

  @override
  String get loadingAnalyticsData => 'Загрузка аналитических данных...';

  @override
  String get tryAgain => 'Попробовать снова';

  @override
  String get failedToInitialize =>
      'Не удалось инициализировать аналитику. Пожалуйста, перезапустите приложение.';

  @override
  String unexpectedError(String error) {
    return 'Произошла непредвиденная ошибка: $error. Пожалуйста, попробуйте позже.';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return 'Ошибка загрузки аналитических данных: $error. Пожалуйста, проверьте подключение и попробуйте снова.';
  }

  @override
  String get customDialogTitle => 'Пользовательский';

  @override
  String get dateRange => 'Диапазон Дат:';

  @override
  String get specificDate => 'Конкретная дата';

  @override
  String get startDate => 'Дата начала: ';

  @override
  String get endDate => 'Дата окончания: ';

  @override
  String get date => 'Дата';

  @override
  String get cancel => 'Отмена';

  @override
  String get apply => 'Применить';

  @override
  String get ok => 'ОК';

  @override
  String get invalidDateRange => 'Недопустимый диапазон дат';

  @override
  String get startDateBeforeEndDate =>
      'Дата начала должна быть раньше или равна дате окончания.';

  @override
  String get totalScreenTime => 'Общее Время Экрана';

  @override
  String get productiveTime => 'Продуктивное Время';

  @override
  String get mostUsedApp => 'Самое Используемое Приложение';

  @override
  String get focusSessions => 'Сессии Фокусировки';

  @override
  String positiveComparison(String percent) {
    return '+$percent% по сравнению с предыдущим периодом';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% по сравнению с предыдущим периодом';
  }

  @override
  String iconLabel(String title) {
    return 'Иконка $title';
  }

  @override
  String get dailyScreenTime => 'ЕЖЕДНЕВНОЕ ВРЕМЯ ЭКРАНА';

  @override
  String get categoryBreakdown => 'РАЗБИВКА ПО КАТЕГОРИЯМ';

  @override
  String get noDataAvailable => 'Данные недоступны';

  @override
  String sectionLabel(String title) {
    return 'Раздел $title';
  }

  @override
  String get detailedApplicationUsage => 'Детальное использование приложений';

  @override
  String get searchApplications => 'Поиск приложений';

  @override
  String get nameHeader => 'Название';

  @override
  String get categoryHeader => 'Категория';

  @override
  String get totalTimeHeader => 'Общее время';

  @override
  String get productivityHeader => 'Продуктивность';

  @override
  String get actionsHeader => 'Действия';

  @override
  String sortByOption(String option) {
    return 'Сортировать по: $option';
  }

  @override
  String get sortByName => 'Название';

  @override
  String get sortByCategory => 'Категория';

  @override
  String get sortByUsage => 'Использование';

  @override
  String get productive => 'Продуктивное';

  @override
  String get nonProductive => 'Непродуктивное';

  @override
  String get noApplicationsMatch =>
      'Нет приложений, соответствующих критериям поиска';

  @override
  String get viewDetails => 'Просмотр деталей';

  @override
  String get usageSummary => 'Сводка использования';

  @override
  String get usageOverPastWeek => 'Использование за прошлую неделю';

  @override
  String get usagePatternByTimeOfDay =>
      'Паттерн использования по времени суток';

  @override
  String get patternAnalysis => 'Анализ паттернов';

  @override
  String get today => 'Сегодня';

  @override
  String get dailyLimit => 'Дневной лимит';

  @override
  String get noLimit => 'Без лимита';

  @override
  String get usageTrend => 'Тренд использования';

  @override
  String get productivity => 'Продуктивность';

  @override
  String get increasing => 'Растёт';

  @override
  String get decreasing => 'Снижается';

  @override
  String get stable => 'Стабильно';

  @override
  String get avgDailyUsage => 'Среднее дневное использование';

  @override
  String get longestSession => 'Самая длинная сессия';

  @override
  String get weeklyTotal => 'Недельный итог';

  @override
  String get noHistoricalData => 'Исторические данные недоступны';

  @override
  String get morning => 'Утро (6-12)';

  @override
  String get afternoon => 'День (12-17)';

  @override
  String get evening => 'Вечер (17-21)';

  @override
  String get night => 'Ночь (21-6)';

  @override
  String get usageInsights => 'Инсайты использования';

  @override
  String get limitStatus => 'Статус лимита';

  @override
  String get close => 'Закрыть';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return 'Вы преимущественно используете $appName в $timeOfDay.';
  }

  @override
  String significantIncrease(String percentage) {
    return 'Ваше использование значительно выросло ($percentage%) по сравнению с предыдущим периодом.';
  }

  @override
  String get trendingUpward =>
      'Ваше использование имеет тенденцию к росту по сравнению с предыдущим периодом.';

  @override
  String significantDecrease(String percentage) {
    return 'Ваше использование значительно снизилось ($percentage%) по сравнению с предыдущим периодом.';
  }

  @override
  String get trendingDownward =>
      'Ваше использование имеет тенденцию к снижению по сравнению с предыдущим периодом.';

  @override
  String get consistentUsage =>
      'Ваше использование было стабильным по сравнению с предыдущим периодом.';

  @override
  String get markedAsProductive =>
      'Это приложение отмечено как продуктивное в ваших настройках.';

  @override
  String get markedAsNonProductive =>
      'Это приложение отмечено как непродуктивное в ваших настройках.';

  @override
  String mostActiveTime(String time) {
    return 'Ваше самое активное время — около $time.';
  }

  @override
  String get noLimitSet =>
      'Лимит использования для этого приложения не установлен.';

  @override
  String get limitReached =>
      'Вы достигли дневного лимита для этого приложения.';

  @override
  String aboutToReachLimit(String remainingTime) {
    return 'Вы близки к достижению дневного лимита, осталось всего $remainingTime.';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return 'Вы использовали $percent% дневного лимита, осталось $remainingTime.';
  }

  @override
  String remainingTime(String time) {
    return 'У вас осталось $time от дневного лимита.';
  }

  @override
  String get todayChart => 'Сегодня';

  @override
  String hourPeriodAM(int hour) {
    return '$hour утра';
  }

  @override
  String hourPeriodPM(int hour) {
    return '$hour вечера';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '$minutesм';
  }

  @override
  String get alertsLimitsTitle => 'Оповещения и лимиты';

  @override
  String get notificationsSettings => 'Настройки уведомлений';

  @override
  String get overallScreenTimeLimit => 'Общий лимит экранного времени';

  @override
  String get applicationLimits => 'Лимиты приложений';

  @override
  String get popupAlerts => 'Всплывающие оповещения';

  @override
  String get frequentAlerts => 'Частые оповещения';

  @override
  String get soundAlerts => 'Звуковые оповещения';

  @override
  String get systemAlerts => 'Системные оповещения';

  @override
  String get dailyTotalLimit => 'Дневной общий лимит: ';

  @override
  String get hours => 'Часы';

  @override
  String get minutes => 'Минуты';

  @override
  String get currentUsage => 'Текущее использование: ';

  @override
  String get tableName => 'Название';

  @override
  String get tableCategory => 'Категория';

  @override
  String get tableDailyLimit => 'Дневной лимит';

  @override
  String get tableCurrentUsage => 'Текущее использование';

  @override
  String get tableStatus => 'Статус';

  @override
  String get tableActions => 'Действия';

  @override
  String get addLimit => 'Добавить лимит';

  @override
  String get noApplicationsToDisplay => 'Нет приложений для отображения';

  @override
  String get statusActive => 'Активен';

  @override
  String get statusOff => 'Выкл';

  @override
  String get durationNone => 'Нет';

  @override
  String get addApplicationLimit => 'Добавить лимит приложения';

  @override
  String get selectApplication => 'Выбрать приложение';

  @override
  String get selectApplicationPlaceholder => 'Выберите приложение';

  @override
  String get enableLimit => 'Включить лимит: ';

  @override
  String editLimitTitle(String appName) {
    return 'Редактировать лимит: $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'Не удалось загрузить данные: $error';
  }

  @override
  String get resetSettingsTitle => 'Сбросить настройки?';

  @override
  String get resetSettingsContent =>
      'Если вы сбросите настройки, вы не сможете их восстановить. Вы хотите сбросить?';

  @override
  String get resetAll => 'Сбросить всё';

  @override
  String get refresh => 'Обновить';

  @override
  String get save => 'Сохранить';

  @override
  String get add => 'Добавить';

  @override
  String get error => 'Ошибка';

  @override
  String get retry => 'Повторить';

  @override
  String get applicationsTitle => 'Приложения';

  @override
  String get searchApplication => 'Поиск приложения';

  @override
  String get tracking => 'Отслеживаемые';

  @override
  String get hiddenVisible => 'Скрытые/Видимые';

  @override
  String get selectCategory => 'Выберите категорию';

  @override
  String get allCategories => 'Все';

  @override
  String get tableScreenTime => 'Экранное время';

  @override
  String get tableTracking => 'Отслеживание';

  @override
  String get tableHidden => 'Скрыто';

  @override
  String get tableEdit => 'Редактировать';

  @override
  String editAppTitle(String appName) {
    return 'Редактировать $appName';
  }

  @override
  String get categorySection => 'Категория';

  @override
  String get customCategory => 'Пользовательская';

  @override
  String get customCategoryPlaceholder =>
      'Введите название пользовательской категории';

  @override
  String get uncategorized => 'Без категории';

  @override
  String get isProductive => 'Продуктивное';

  @override
  String get trackUsage => 'Отслеживать использование';

  @override
  String get visibleInReports => 'Видимое в отчётах';

  @override
  String get timeLimitsSection => 'Временные лимиты';

  @override
  String get enableDailyLimit => 'Включить дневной лимит';

  @override
  String get setDailyTimeLimit => 'Установить дневной лимит времени:';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String errorLoadingData(String error) {
    return 'Ошибка загрузки данных обзора: $error';
  }

  @override
  String get focusModeTitle => 'Режим фокусировки';

  @override
  String get historySection => 'История';

  @override
  String get trendsSection => 'Тренды';

  @override
  String get timeDistributionSection => 'Распределение времени';

  @override
  String get sessionHistorySection => 'История сессий';

  @override
  String get workSession => 'Рабочая сессия';

  @override
  String get shortBreak => 'Короткий перерыв';

  @override
  String get longBreak => 'Длинный перерыв';

  @override
  String get dateHeader => 'Дата';

  @override
  String get durationHeader => 'Продолжительность';

  @override
  String get monday => 'Понедельник';

  @override
  String get tuesday => 'Вторник';

  @override
  String get wednesday => 'Среда';

  @override
  String get thursday => 'Четверг';

  @override
  String get friday => 'Пятница';

  @override
  String get saturday => 'Суббота';

  @override
  String get sunday => 'Воскресенье';

  @override
  String get focusModeSettingsTitle => 'Настройки режима фокусировки';

  @override
  String get modeCustom => 'Пользовательский';

  @override
  String get modeDeepWork => 'Глубокая работа (60 мин)';

  @override
  String get modeQuickTasks => 'Быстрые задачи (25 мин)';

  @override
  String get modeReading => 'Чтение (45 мин)';

  @override
  String workDurationLabel(int minutes) {
    return 'Продолжительность работы: $minutes мин';
  }

  @override
  String shortBreakLabel(int minutes) {
    return 'Короткий перерыв';
  }

  @override
  String longBreakLabel(int minutes) {
    return 'Длинный перерыв';
  }

  @override
  String get autoStartNextSession => 'Автозапуск следующей сессии';

  @override
  String get blockDistractions =>
      'Блокировать отвлечения во время режима фокусировки';

  @override
  String get enableNotifications => 'Включить уведомления';

  @override
  String get saved => 'Сохранено';

  @override
  String errorLoadingFocusModeData(String error) {
    return 'Ошибка загрузки данных режима фокусировки: $error';
  }

  @override
  String get overviewTitle => 'Обзор за сегодня';

  @override
  String get startFocusMode => 'Запустить режим фокусировки';

  @override
  String get loadingProductivityData =>
      'Загрузка ваших данных продуктивности...';

  @override
  String get noActivityDataAvailable => 'Данные об активности пока недоступны';

  @override
  String get startUsingApplications =>
      'Начните использовать приложения для отслеживания экранного времени и продуктивности.';

  @override
  String get refreshData => 'Обновить данные';

  @override
  String get topApplications => 'Топ приложений';

  @override
  String get noAppUsageDataAvailable =>
      'Данные об использовании приложений пока недоступны';

  @override
  String get noApplicationDataAvailable => 'Данные о приложениях недоступны';

  @override
  String get noCategoryDataAvailable => 'Данные о категориях недоступны';

  @override
  String get noApplicationLimitsSet => 'Лимиты приложений не установлены';

  @override
  String get screenLabel => 'Экран';

  @override
  String get timeLabel => 'Время';

  @override
  String get productiveLabel => 'Продуктивное';

  @override
  String get scoreLabel => 'Оценка';

  @override
  String get defaultNone => 'Нет';

  @override
  String get defaultTime => '0ч 0м';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => 'Неизвестно';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get generalSection => 'Общие';

  @override
  String get notificationsSection => 'Уведомления';

  @override
  String get dataSection => 'Данные';

  @override
  String get versionSection => 'Версия';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageDescription => 'Язык приложения';

  @override
  String get startupBehaviourTitle => 'Поведение при запуске';

  @override
  String get startupBehaviourDescription => 'Запускать при старте ОС';

  @override
  String get launchMinimizedTitle => 'Запускать свёрнутым';

  @override
  String get launchMinimizedDescription =>
      'Запускать приложение в системном трее (рекомендуется для Windows 10)';

  @override
  String get browserExtensionTitle => 'Расширение браузера';

  @override
  String get browserExtensionDescription =>
      'Разрешить расширению браузера Scolect подключаться и синхронизировать данные об использовании сайтов';

  @override
  String get crashReportingTitle => 'Отчеты о сбоях';

  @override
  String get crashReportingDescription =>
      'Отправляйте анонимные отчеты о сбоях, чтобы помочь улучшить Scolect. Не содержит личных данных или истории использования.';

  @override
  String get notificationsTitle => 'Уведомления';

  @override
  String get notificationsAllDescription => 'Все уведомления приложения';

  @override
  String get focusModeNotificationsTitle => 'Режим фокусировки';

  @override
  String get focusModeNotificationsDescription =>
      'Все уведомления для режима фокусировки';

  @override
  String get screenTimeNotificationsTitle => 'Экранное время';

  @override
  String get screenTimeNotificationsDescription =>
      'Все уведомления для ограничения экранного времени';

  @override
  String get appScreenTimeNotificationsTitle => 'Экранное время приложений';

  @override
  String get appScreenTimeNotificationsDescription =>
      'Все уведомления для ограничения экранного времени приложений';

  @override
  String get frequentAlertsTitle => 'Интервал частых оповещений';

  @override
  String get frequentAlertsDescription =>
      'Установить интервал для частых уведомлений (минуты)';

  @override
  String get clearDataTitle => 'Очистить данные';

  @override
  String get clearDataDescription => 'Очистить всю историю и связанные данные';

  @override
  String get resetSettingsTitle2 => 'Сбросить настройки';

  @override
  String get resetSettingsDescription => 'Сбросить все настройки';

  @override
  String get versionTitle => 'Версия';

  @override
  String get versionDescription => 'Текущая версия приложения';

  @override
  String get contactButton => 'Связаться';

  @override
  String get reportBugButton => 'Сообщить об ошибке';

  @override
  String get submitFeedbackButton => 'Отправить отзыв';

  @override
  String get githubButton => 'Github';

  @override
  String get clearDataDialogTitle => 'Очистить данные?';

  @override
  String get clearDataDialogContent =>
      'Это очистит всю историю и связанные данные. Вы не сможете их восстановить. Вы хотите продолжить?';

  @override
  String get clearDataButtonLabel => 'Очистить данные';

  @override
  String get resetSettingsDialogTitle => 'Сбросить настройки?';

  @override
  String get resetSettingsDialogContent =>
      'Это сбросит все настройки к значениям по умолчанию. Вы хотите продолжить?';

  @override
  String get resetButtonLabel => 'Сбросить';

  @override
  String get cancelButton => 'Отмена';

  @override
  String couldNotLaunchUrl(String url) {
    return 'Не удалось открыть $url';
  }

  @override
  String errorMessage(String message) {
    return 'Ошибка: $message';
  }

  @override
  String get chart_focusTrends => 'Тренды фокусировки';

  @override
  String get chart_sessionCount => 'Количество сессий';

  @override
  String get chart_avgDuration => 'Средняя продолжительность';

  @override
  String get chart_totalFocus => 'Общее время фокусировки';

  @override
  String get chart_yAxis_sessions => 'Сессии';

  @override
  String get chart_yAxis_minutes => 'Минуты';

  @override
  String get chart_yAxis_value => 'Значение';

  @override
  String get chart_monthOverMonthChange =>
      'Изменение по сравнению с прошлым месяцем: ';

  @override
  String get chart_customRange => 'Пользовательский диапазон';

  @override
  String get day_monday => 'Понедельник';

  @override
  String get day_mondayShort => 'Пн';

  @override
  String get day_mondayAbbr => 'Пн';

  @override
  String get day_tuesday => 'Вторник';

  @override
  String get day_tuesdayShort => 'Вт';

  @override
  String get day_tuesdayAbbr => 'Вт';

  @override
  String get day_wednesday => 'Среда';

  @override
  String get day_wednesdayShort => 'Ср';

  @override
  String get day_wednesdayAbbr => 'Ср';

  @override
  String get day_thursday => 'Четверг';

  @override
  String get day_thursdayShort => 'Чт';

  @override
  String get day_thursdayAbbr => 'Чт';

  @override
  String get day_friday => 'Пятница';

  @override
  String get day_fridayShort => 'Пт';

  @override
  String get day_fridayAbbr => 'Пт';

  @override
  String get day_saturday => 'Суббота';

  @override
  String get day_saturdayShort => 'Сб';

  @override
  String get day_saturdayAbbr => 'Сб';

  @override
  String get day_sunday => 'Воскресенье';

  @override
  String get day_sundayShort => 'Вс';

  @override
  String get day_sundayAbbr => 'Вс';

  @override
  String time_hours(int count) {
    return '$countч';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count мин';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date: $hoursч $minutesм';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count часов';
  }

  @override
  String get month_january => 'Январь';

  @override
  String get month_januaryShort => 'Янв';

  @override
  String get month_february => 'Февраль';

  @override
  String get month_februaryShort => 'Фев';

  @override
  String get month_march => 'Март';

  @override
  String get month_marchShort => 'Мар';

  @override
  String get month_april => 'Апрель';

  @override
  String get month_aprilShort => 'Апр';

  @override
  String get month_may => 'Май';

  @override
  String get month_mayShort => 'Май';

  @override
  String get month_june => 'Июнь';

  @override
  String get month_juneShort => 'Июн';

  @override
  String get month_july => 'Июль';

  @override
  String get month_julyShort => 'Июл';

  @override
  String get month_august => 'Август';

  @override
  String get month_augustShort => 'Авг';

  @override
  String get month_september => 'Сентябрь';

  @override
  String get month_septemberShort => 'Сен';

  @override
  String get month_october => 'Октябрь';

  @override
  String get month_octoberShort => 'Окт';

  @override
  String get month_november => 'Ноябрь';

  @override
  String get month_novemberShort => 'Ноя';

  @override
  String get month_december => 'Декабрь';

  @override
  String get month_decemberShort => 'Дек';

  @override
  String get categoryAll => 'Все';

  @override
  String get categoryProductivity => 'Продуктивность';

  @override
  String get categoryDevelopment => 'Разработка';

  @override
  String get categorySocialMedia => 'Социальные сети';

  @override
  String get categoryEntertainment => 'Развлечения';

  @override
  String get categoryGaming => 'Игры';

  @override
  String get categoryCommunication => 'Общение';

  @override
  String get categoryWebBrowsing => 'Веб-сёрфинг';

  @override
  String get categoryCreative => 'Творчество';

  @override
  String get categoryEducation => 'Образование';

  @override
  String get categoryUtility => 'Утилиты';

  @override
  String get categoryUncategorized => 'Без категории';

  @override
  String get categoryNews => 'Новости';

  @override
  String get categoryShopping => 'Покупки';

  @override
  String get categoryFinance => 'Финансы';

  @override
  String get categoryHealthFitness => 'Здоровье и фитнес';

  @override
  String get categoryTravel => 'Путешествия';

  @override
  String get categoryMusic => 'Музыка';

  @override
  String get categorySports => 'Спорт';

  @override
  String get categoryFoodDrink => 'Еда и напитки';

  @override
  String get categoryReference => 'Справочники';

  @override
  String get categorySearch => 'Поиск';

  @override
  String get categorySecurity => 'Безопасность';

  @override
  String get categoryAITools => 'ИИ-инструменты';

  @override
  String get categoryBusiness => 'Бизнес';

  @override
  String get categoryAdult => 'Для взрослых';

  @override
  String get categoryDating => 'Знакомства';

  @override
  String get categoryGambling => 'Азартные игры';

  @override
  String get categoryBlogsPublishing => 'Блоги и публикации';

  @override
  String get categoryJobsCareers => 'Работа и карьера';

  @override
  String get categoryGovernment => 'Госуслуги';

  @override
  String get categoryBooksReading => 'Книги и чтение';

  @override
  String get categorySystem => 'Система';

  @override
  String get categoryLifestyle => 'Образ жизни';

  @override
  String get categoryRealEstate => 'Недвижимость';

  @override
  String get categoryPhotography => 'Фотография';

  @override
  String get appMicrosoftWord => 'Microsoft Word';

  @override
  String get appExcel => 'Excel';

  @override
  String get appPowerPoint => 'PowerPoint';

  @override
  String get appGoogleDocs => 'Google Документы';

  @override
  String get appNotion => 'Notion';

  @override
  String get appEvernote => 'Evernote';

  @override
  String get appTrello => 'Trello';

  @override
  String get appAsana => 'Asana';

  @override
  String get appSlack => 'Slack';

  @override
  String get appMicrosoftTeams => 'Microsoft Teams';

  @override
  String get appZoom => 'Zoom';

  @override
  String get appGoogleCalendar => 'Google Календарь';

  @override
  String get appAppleCalendar => 'Календарь';

  @override
  String get appVisualStudioCode => 'Visual Studio Code';

  @override
  String get appTerminal => 'Терминал';

  @override
  String get appCommandPrompt => 'Командная строка';

  @override
  String get appChrome => 'Chrome';

  @override
  String get appFirefox => 'Firefox';

  @override
  String get appSafari => 'Safari';

  @override
  String get appEdge => 'Edge';

  @override
  String get appOpera => 'Opera';

  @override
  String get appBrave => 'Brave';

  @override
  String get appNetflix => 'Netflix';

  @override
  String get appYouTube => 'YouTube';

  @override
  String get appSpotify => 'Spotify';

  @override
  String get appAppleMusic => 'Apple Music';

  @override
  String get appCalculator => 'Калькулятор';

  @override
  String get appNotes => 'Заметки';

  @override
  String get appSystemPreferences => 'Системные настройки';

  @override
  String get appTaskManager => 'Диспетчер задач';

  @override
  String get appFileExplorer => 'Проводник';

  @override
  String get appDropbox => 'Dropbox';

  @override
  String get appGoogleDrive => 'Google Диск';

  @override
  String get loadingApplication => 'Загрузка приложения...';

  @override
  String get loadingData => 'Загрузка данных...';

  @override
  String get reportsError => 'Ошибка';

  @override
  String get reportsRetry => 'Повторить';

  @override
  String get backupRestoreSection => 'Резервное копирование и восстановление';

  @override
  String get backupRestoreTitle => 'Резервное копирование и восстановление';

  @override
  String get exportDataTitle => 'Экспорт данных';

  @override
  String get exportDataDescription =>
      'Создать резервную копию всех ваших данных';

  @override
  String get importDataTitle => 'Импорт данных';

  @override
  String get importDataDescription => 'Восстановить из файла резервной копии';

  @override
  String get exportButton => 'Экспорт';

  @override
  String get importButton => 'Импорт';

  @override
  String get closeButton => 'Закрыть';

  @override
  String get noButton => 'Нет';

  @override
  String get shareButton => 'Поделиться';

  @override
  String get exportStarting => 'Начало экспорта...';

  @override
  String get exportSuccessful => 'Экспорт Успешен';

  @override
  String get exportFailed => 'Ошибка Экспорта';

  @override
  String get exportComplete => 'Экспорт завершён';

  @override
  String get shareFailed => 'Не удалось поделиться файлом';

  @override
  String get shareBackupQuestion => 'Хотите поделиться файлом резервной копии?';

  @override
  String get importStarting => 'Начало импорта...';

  @override
  String get importSuccessful => 'Импорт успешен!';

  @override
  String get importFailed => 'Ошибка импорта';

  @override
  String get importOptionsTitle => 'Параметры импорта';

  @override
  String get importOptionsQuestion => 'Как вы хотите импортировать данные?';

  @override
  String get replaceModeTitle => 'Заменить';

  @override
  String get replaceModeDescription => 'Заменить все существующие данные';

  @override
  String get mergeModeTitle => 'Объединить';

  @override
  String get mergeModeDescription => 'Объединить с существующими данными';

  @override
  String get appendModeTitle => 'Добавить';

  @override
  String get appendModeDescription => 'Добавить только новые записи';

  @override
  String get warningTitle => '⚠️ Предупреждение';

  @override
  String get replaceWarningMessage =>
      'Это заменит ВСЕ ваши существующие данные. Вы уверены, что хотите продолжить?';

  @override
  String get replaceAllButton => 'Заменить всё';

  @override
  String get fileLabel => 'Файл';

  @override
  String get sizeLabel => 'Размер';

  @override
  String get recordsLabel => 'Записи';

  @override
  String get usageRecordsLabel => 'Записи использования';

  @override
  String get focusSessionsLabel => 'Сессии фокусировки';

  @override
  String get appMetadataLabel => 'Метаданные приложений';

  @override
  String get updatedLabel => 'Обновлено';

  @override
  String get skippedLabel => 'Пропущено';

  @override
  String get activityTrackingSection => 'Отслеживание Активности';

  @override
  String get idleDetectionTitle => 'Обнаружение Бездействия';

  @override
  String get idleDetectionDescription =>
      'Прекратить отслеживание при неактивности';

  @override
  String get keepActiveDuringMediaTitle =>
      'Оставаться активным во время воспроизведения медиа';

  @override
  String get keepActiveDuringMediaDescription =>
      'Игнорировать паузу простоя во время воспроизведения видео или аудио (например, YouTube, Netflix)';

  @override
  String get pauseOnWindowBlurTitle => 'Пауза при потере фокуса окна';

  @override
  String get pauseOnWindowBlurDescription =>
      'Приостанавливать отслеживание, когда окно браузера теряет фокус';

  @override
  String get ignoreWindowBlurOnMediaTitle =>
      'Игнорировать расфокусировку окна при воспроизведении медиа';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      'Сохранять отслеживание активным при переключении экранов во время воспроизведения видео или аудио';

  @override
  String get pauseOnTabUnfocusTitle =>
      'Пауза при переключении или расфокусировке вкладки';

  @override
  String get pauseOnTabUnfocusDescription =>
      'Приостанавливать отслеживание, когда вкладка неактивна или находится в фоне';

  @override
  String get idleTimeoutTitle => 'Тайм-аут Бездействия';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'Время до признания бездействующим ($timeout)';
  }

  @override
  String get advancedWarning =>
      'Расширенные функции могут увеличить использование ресурсов. Включайте только при необходимости.';

  @override
  String get monitorAudioTitle => 'Мониторинг Системного Звука';

  @override
  String get monitorAudioDescription =>
      'Обнаружение активности по воспроизведению звука';

  @override
  String get audioSensitivityTitle => 'Чувствительность Звука';

  @override
  String audioSensitivityDescription(String value) {
    return 'Порог обнаружения ($value)';
  }

  @override
  String get monitorControllersTitle => 'Мониторинг Игровых Контроллеров';

  @override
  String get monitorControllersDescription =>
      'Обнаружение контроллеров Xbox/XInput';

  @override
  String get monitorHIDTitle => 'Мониторинг HID Устройств';

  @override
  String get monitorHIDDescription =>
      'Обнаружение рулей, планшетов, пользовательских устройств';

  @override
  String get setIdleTimeoutTitle => 'Установить Тайм-аут Бездействия';

  @override
  String get idleTimeoutDialogDescription =>
      'Выберите, сколько ждать перед признанием вас бездействующим:';

  @override
  String get seconds30 => '30 секунд';

  @override
  String get minute1 => '1 минута';

  @override
  String get minutes2 => '2 минуты';

  @override
  String get minutes5 => '5 минут';

  @override
  String get minutes10 => '10 минут';

  @override
  String get customOption => 'Пользовательский';

  @override
  String get customDurationTitle => 'Пользовательская Длительность';

  @override
  String get minutesLabel => 'Минуты';

  @override
  String get secondsLabel => 'Секунды';

  @override
  String get minAbbreviation => 'мин';

  @override
  String get secAbbreviation => 'сек';

  @override
  String totalLabel(String duration) {
    return 'Итого: $duration';
  }

  @override
  String minimumError(String value) {
    return 'Минимум $value';
  }

  @override
  String maximumError(String value) {
    return 'Максимум $value';
  }

  @override
  String rangeInfo(String min, String max) {
    return 'Диапазон: $min - $max';
  }

  @override
  String get saveButton => 'Сохранить';

  @override
  String timeFormatSeconds(int seconds) {
    return '$secondsс';
  }

  @override
  String get timeFormatMinute => '1 мин';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes мин $secondsс';
  }

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeTitle => 'Тема';

  @override
  String get themeDescription => 'Цветовая тема приложения';

  @override
  String get voiceGenderTitle => 'Пол голоса';

  @override
  String get voiceGenderDescription =>
      'Выберите пол голоса для уведомлений таймера';

  @override
  String get voiceGenderMale => 'Мужской';

  @override
  String get voiceGenderFemale => 'Женский';

  @override
  String get alertsLimitsSubtitle =>
      'Управляйте лимитами экранного времени и уведомлениями';

  @override
  String get applicationsSubtitle => 'Управляйте отслеживаемыми приложениями';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложений',
      few: '$count приложения',
      one: '1 приложение',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'Приложения не найдены';

  @override
  String get tryAdjustingFilters => 'Попробуйте настроить фильтры';

  @override
  String get configureAppSettings => 'Настроить параметры приложения';

  @override
  String get behaviorSection => 'Поведение';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вопросов в 7 категориях',
      few: '$count вопроса в 7 категориях',
      one: '1 вопрос в 7 категориях',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'Поиск справки...';

  @override
  String get quickNavGeneral => 'Общие';

  @override
  String get quickNavApps => 'Приложения';

  @override
  String get quickNavReports => 'Отчеты';

  @override
  String get quickNavFocus => 'Фокус';

  @override
  String get noResultsFound => 'Результаты не найдены';

  @override
  String get tryDifferentKeywords =>
      'Попробуйте поискать с другими ключевыми словами';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get greetingMorning =>
      'Доброе утро! Вот краткая информация о вашей активности.';

  @override
  String get greetingAfternoon =>
      'Добрый день! Вот краткая информация о вашей активности.';

  @override
  String get greetingEvening =>
      'Добрый вечер! Вот краткая информация о вашей активности.';

  @override
  String get screenTimeProgress => 'Экранное\nВремя';

  @override
  String get productiveScoreProgress => 'Показатель\nПродуктивности';

  @override
  String get focusModeSubtitle =>
      'Оставайтесь сосредоточенными, будьте продуктивны';

  @override
  String get thisWeek => 'Эта неделя';

  @override
  String get sessions => 'Сессии';

  @override
  String get totalTime => 'Общее время';

  @override
  String get avgLength => 'Средняя длительность';

  @override
  String get focusTime => 'Время фокуса';

  @override
  String get paused => 'Приостановлено';

  @override
  String get shortBreakStatus => 'Короткий перерыв';

  @override
  String get longBreakStatus => 'Длинный перерыв';

  @override
  String get readyToFocus => 'Готов к фокусировке';

  @override
  String get focus => 'Фокус';

  @override
  String get restartSession => 'Перезапустить сессию';

  @override
  String get skipToNext => 'Перейти к следующему';

  @override
  String get settings => 'Настройки';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сессий завершено',
      few: '$count сессии завершены',
      one: '1 сессия завершена',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => 'Предустановка режима фокуса';

  @override
  String get focusDuration => 'Продолжительность фокуса';

  @override
  String minutesFormat(int minutes) {
    return '$minutes мин';
  }

  @override
  String get shortBreakDuration => 'Короткий перерыв';

  @override
  String get longBreakDuration => 'Длинный перерыв';

  @override
  String get enableSounds => 'Включить звуки';

  @override
  String get focus_mode_this_week => 'На этой неделе';

  @override
  String get focus_mode_best_day => 'Лучший день';

  @override
  String focus_mode_sessions_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сеанса',
      many: '$count сеансов',
      few: '$count сеанса',
      one: '1 сеанс',
    );
    return '$_temp0';
  }

  @override
  String get focus_mode_no_data_yet => 'Данных пока нет';

  @override
  String get chart_current => 'Текущий';

  @override
  String get chart_previous => 'Предыдущий';

  @override
  String get permission_error => 'Ошибка разрешения';

  @override
  String get notification_permission_denied =>
      'Разрешение на уведомления отклонено';

  @override
  String get notification_permission_denied_message =>
      'ScreenTime требуется разрешение на уведомления для отправки предупреждений и напоминаний.\n\nХотите открыть системные настройки, чтобы включить уведомления?';

  @override
  String get notification_permission_denied_hint =>
      'Откройте системные настройки, чтобы включить уведомления для ScreenTime.';

  @override
  String get notification_permission_required =>
      'Требуется разрешение на уведомления';

  @override
  String get notification_permission_required_message =>
      'ScreenTime требуется разрешение для отправки уведомлений.';

  @override
  String get open_settings => 'Открыть настройки';

  @override
  String get allow_notifications => 'Разрешить уведомления';

  @override
  String get permission_allowed => 'Разрешено';

  @override
  String get permission_denied => 'Отклонено';

  @override
  String get permission_not_set => 'Не установлено';

  @override
  String get on => 'Вкл';

  @override
  String get off => 'Выкл';

  @override
  String get enable_notification_permission_hint =>
      'Включите разрешение на уведомления для получения оповещений';

  @override
  String minutes_format(int minutes) {
    return '$minutes мин';
  }

  @override
  String get chart_average => 'Средний';

  @override
  String get chart_peak => 'Пик';

  @override
  String get chart_lowest => 'Самый низкий';

  @override
  String get active => 'Активно';

  @override
  String get disabled => 'Отключено';

  @override
  String get advanced_options => 'Расширенные параметры';

  @override
  String get sync_ready => 'Синхронизация готова';

  @override
  String get success => 'Успех';

  @override
  String get destructive_badge => 'Деструктивный';

  @override
  String get recommended_badge => 'Рекомендуется';

  @override
  String get safe_badge => 'Безопасный';

  @override
  String get overview => 'Обзор';

  @override
  String get patterns => 'Шаблоны';

  @override
  String get apps => 'Приложения';

  @override
  String get sortAscending => 'Сортировать по возрастанию';

  @override
  String get sortDescending => 'Сортировать по убыванию';

  @override
  String applicationsShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показано $count приложения',
      many: 'Показано $count приложений',
      few: 'Показано $count приложения',
      one: 'Показано $count приложение',
    );
    return '$_temp0';
  }

  @override
  String valueLabel(String value) {
    return 'Значение: $value';
  }

  @override
  String appsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложения',
      many: '$count приложений',
      few: '$count приложения',
      one: '1 приложение',
    );
    return '$_temp0';
  }

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count категории',
      many: '$count категорий',
      few: '$count категории',
      one: '1 категория',
    );
    return '$_temp0';
  }

  @override
  String get systemNotificationsDisabled =>
      'Системные уведомления отключены. Включите их в системных настройках для оповещений о фокусе.';

  @override
  String get openSystemSettings => 'Открыть Системные Настройки';

  @override
  String get appNotificationsDisabled =>
      'Уведомления отключены в настройках приложения. Включите их для получения оповещений о фокусе.';

  @override
  String get goToSettings => 'Перейти в Настройки';

  @override
  String get focusModeNotificationsDisabled =>
      'Уведомления режима фокусировки отключены. Включите их для получения оповещений о сеансах.';

  @override
  String get notificationsDisabled => 'Уведомления Отключены';

  @override
  String get dontShowAgain => 'Больше не показывать';

  @override
  String get systemSettingsRequired => 'Требуются Системные Настройки';

  @override
  String get notificationsDisabledSystemLevel =>
      'Уведомления отключены на системном уровне. Чтобы включить:';

  @override
  String get step1OpenSystemSettings =>
      '1. Откройте Системные Настройки (Системные Параметры)';

  @override
  String get step2GoToNotifications => '2. Перейдите в Уведомления';

  @override
  String get step3FindApp => '3. Найдите и выберите Scolect';

  @override
  String get step4EnableNotifications =>
      '4. Включите \"Разрешить уведомления\"';

  @override
  String get returnToAppMessage =>
      'Затем вернитесь в это приложение, и уведомления будут работать.';

  @override
  String get gotIt => 'Понятно';

  @override
  String get noSessionsYet => 'Пока нет сеансов';

  @override
  String applicationsTracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отслеживается $count приложения',
      many: 'Отслеживается $count приложений',
      few: 'Отслеживается $count приложения',
      one: 'Отслеживается $count приложение',
    );
    return '$_temp0';
  }

  @override
  String get applicationHeader => 'Приложение';

  @override
  String get currentUsageHeader => 'Текущее использование';

  @override
  String get dailyLimitHeader => 'Дневной лимит';

  @override
  String get edit => 'Редактировать';

  @override
  String get showPopupNotifications => 'Показывать всплывающие уведомления';

  @override
  String get moreFrequentReminders => 'Более частые напоминания';

  @override
  String get playSoundWithAlerts => 'Воспроизводить звук с оповещениями';

  @override
  String get systemTrayNotifications => 'Уведомления в системном трее';

  @override
  String screenTimeUsed(String current, String limit) {
    return '$current / $limit использовано';
  }

  @override
  String get todaysScreenTime => 'Время экрана сегодня';

  @override
  String get activeLimits => 'Активные лимиты';

  @override
  String get nearLimit => 'Близко к лимиту';

  @override
  String get colorPickerSpectrum => 'Спектр';

  @override
  String get colorPickerPresets => 'Пресеты';

  @override
  String get colorPickerSliders => 'Ползунки';

  @override
  String get colorPickerBasicColors => 'Основные цвета';

  @override
  String get colorPickerExtendedPalette => 'Расширенная палитра';

  @override
  String get colorPickerRed => 'Красный';

  @override
  String get colorPickerGreen => 'Зеленый';

  @override
  String get colorPickerBlue => 'Синий';

  @override
  String get colorPickerHue => 'Оттенок';

  @override
  String get colorPickerSaturation => 'Насыщенность';

  @override
  String get colorPickerBrightness => 'Яркость';

  @override
  String get colorPickerHexColor => 'Шестнадцатеричный цвет';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => 'Выбрать';

  @override
  String get themeCustomization => 'Настройка темы';

  @override
  String get chooseThemePreset => 'Выбрать пресет темы';

  @override
  String get yourCustomThemes => 'Ваши пользовательские темы';

  @override
  String get createCustomTheme => 'Создать пользовательскую тему';

  @override
  String get designOwnColorScheme => 'Создайте свою собственную цветовую схему';

  @override
  String get newTheme => 'Новая тема';

  @override
  String get editCurrentTheme => 'Редактировать текущую тему';

  @override
  String customizeColorsFor(String themeName) {
    return 'Настроить цвета для $themeName';
  }

  @override
  String customThemeNumber(int number) {
    return 'Пользовательская тема $number';
  }

  @override
  String get deleteCustomTheme => 'Удалить пользовательскую тему';

  @override
  String confirmDeleteTheme(String themeName) {
    return 'Вы уверены, что хотите удалить \"$themeName\"?';
  }

  @override
  String get delete => 'Удалить';

  @override
  String get customizeTheme => 'Настроить тему';

  @override
  String get preview => 'Предпросмотр';

  @override
  String get themeName => 'Название темы';

  @override
  String get brandColors => 'Фирменные цвета';

  @override
  String get lightTheme => 'Светлая тема';

  @override
  String get darkTheme => 'Темная тема';

  @override
  String get reset => 'Сбросить';

  @override
  String get saveTheme => 'Сохранить тему';

  @override
  String get customTheme => 'Пользовательская тема';

  @override
  String get primaryColors => 'Основные цвета';

  @override
  String get primaryColorsDesc =>
      'Основные акцентные цвета, используемые во всем приложении';

  @override
  String get primaryAccent => 'Основной акцент';

  @override
  String get primaryAccentDesc => 'Основной фирменный цвет, кнопки, ссылки';

  @override
  String get secondaryAccent => 'Вторичный акцент';

  @override
  String get secondaryAccentDesc => 'Дополнительный акцент для градиентов';

  @override
  String get semanticColors => 'Семантические цвета';

  @override
  String get semanticColorsDesc => 'Цвета, передающие смысл и состояние';

  @override
  String get successColor => 'Цвет успеха';

  @override
  String get successColorDesc => 'Положительные действия, подтверждения';

  @override
  String get warningColor => 'Цвет предупреждения';

  @override
  String get warningColorDesc => 'Осторожность, ожидающие состояния';

  @override
  String get errorColor => 'Цвет ошибки';

  @override
  String get errorColorDesc => 'Ошибки, разрушительные действия';

  @override
  String get backgroundColors => 'Цвета фона';

  @override
  String get backgroundColorsLightDesc =>
      'Основные фоновые поверхности для светлого режима';

  @override
  String get backgroundColorsDarkDesc =>
      'Основные фоновые поверхности для темного режима';

  @override
  String get background => 'Фон';

  @override
  String get backgroundDesc => 'Основной фон приложения';

  @override
  String get surface => 'Поверхность';

  @override
  String get surfaceDesc => 'Карточки, диалоги, приподнятые поверхности';

  @override
  String get surfaceSecondary => 'Вторичная поверхность';

  @override
  String get surfaceSecondaryDesc => 'Вторичные карточки, боковые панели';

  @override
  String get border => 'Граница';

  @override
  String get borderDesc => 'Разделители, границы карточек';

  @override
  String get textColors => 'Цвета текста';

  @override
  String get textColorsLightDesc => 'Типографические цвета для светлого режима';

  @override
  String get textColorsDarkDesc => 'Типографические цвета для темного режима';

  @override
  String get textPrimary => 'Основной текст';

  @override
  String get textPrimaryDesc => 'Заголовки, важный текст';

  @override
  String get textSecondary => 'Вторичный текст';

  @override
  String get textSecondaryDesc => 'Описания, подписи';

  @override
  String previewMode(String mode) {
    return 'Предпросмотр: режим $mode';
  }

  @override
  String get dark => 'Темный';

  @override
  String get light => 'Светлый';

  @override
  String get sampleCardTitle => 'Название примерной карточки';

  @override
  String get sampleSecondaryText =>
      'Это вторичный текст, который отображается ниже.';

  @override
  String get primary => 'Основной';

  @override
  String get secondary => 'Вторичный';

  @override
  String get warning => 'Предупреждение';

  @override
  String get launchAtStartupTitle => 'Запуск при старте';

  @override
  String get launchAtStartupDescription =>
      'Автоматически запускать Scolect при входе в систему на вашем компьютере';

  @override
  String get inputMonitoringPermissionTitle =>
      'Мониторинг клавиатуры недоступен';

  @override
  String get inputMonitoringPermissionDescription =>
      'Включите разрешение на мониторинг ввода для отслеживания активности клавиатуры. В настоящее время отслеживается только ввод мыши.';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get permissionGrantedTitle => 'Разрешение предоставлено';

  @override
  String get permissionGrantedDescription =>
      'Для применения мониторинга ввода необходимо перезапустить приложение.';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get restartRequiredTitle => 'Требуется перезапуск';

  @override
  String get restartRequiredDescription =>
      'Чтобы включить мониторинг клавиатуры, приложение необходимо перезапустить. Это требование macOS.';

  @override
  String get restartNote =>
      'После перезапуска приложение автоматически запустится снова.';

  @override
  String get restartNow => 'Перезапустить сейчас';

  @override
  String get restartLater => 'Перезапустить позже';

  @override
  String get restartFailedTitle => 'Ошибка перезапуска';

  @override
  String get restartFailedMessage =>
      'Не удалось автоматически перезапустить приложение. Пожалуйста, выйдите (Cmd+Q) и запустите его вручную.';

  @override
  String get exportAnalyticsReport => 'Экспорт Аналитического Отчёта';

  @override
  String get chooseExportFormat => 'Выберите формат экспорта:';

  @override
  String get beautifulExcelReport => 'Красивый Excel Отчёт';

  @override
  String get beautifulExcelReportDescription =>
      'Великолепная, красочная таблица с диаграммами, эмодзи и аналитикой ✨';

  @override
  String get excelReportIncludes => 'Excel отчёт включает:';

  @override
  String get summarySheetDescription =>
      '📊 Лист Сводки - Ключевые показатели с трендами';

  @override
  String get dailyBreakdownDescription =>
      '📅 Ежедневная Разбивка - Визуальные паттерны использования';

  @override
  String get appsSheetDescription =>
      '📱 Лист Приложений - Подробные рейтинги приложений';

  @override
  String get insightsDescription => '💡 Инсайты - Умные рекомендации';

  @override
  String get beautifulExcelExportSuccess =>
      'Красивый Excel отчёт успешно экспортирован! 🎉';

  @override
  String failedToExportReport(String error) {
    return 'Не удалось экспортировать отчёт: $error';
  }

  @override
  String get exporting => 'Экспорт...';

  @override
  String get exportExcel => 'Экспорт Excel';

  @override
  String get saveAnalyticsReport => 'Сохранить Аналитический Отчёт';

  @override
  String analyticsReportFileName(String timestamp) {
    return 'аналитический_отчёт_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => 'ОТЧЁТ ОБ АНАЛИЗЕ ИСПОЛЬЗОВАНИЯ';

  @override
  String get generated => 'Создан:';

  @override
  String get period => 'Период:';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate по $endDate';
  }

  @override
  String get keyMetrics => 'КЛЮЧЕВЫЕ ПОКАЗАТЕЛИ';

  @override
  String get metric => 'Показатель';

  @override
  String get value => 'Значение';

  @override
  String get change => 'Изменение';

  @override
  String get trend => 'Тренд';

  @override
  String get productivityRate => 'Уровень Продуктивности';

  @override
  String get trendUp => 'Рост';

  @override
  String get trendDown => 'Снижение';

  @override
  String get trendExcellent => 'Отлично';

  @override
  String get trendGood => 'Хорошо';

  @override
  String get trendNeedsImprovement => 'Требует Улучшения';

  @override
  String get trendActive => 'Активен';

  @override
  String get trendNone => 'Нет';

  @override
  String get trendTop => 'Топ';

  @override
  String get category => 'Категория';

  @override
  String get percentage => 'Процент';

  @override
  String get visual => 'Визуально';

  @override
  String get statistics => 'СТАТИСТИКА';

  @override
  String get averageDaily => 'Среднее за День';

  @override
  String get highestDay => 'Самый Высокий День';

  @override
  String get lowestDay => 'Самый Низкий День';

  @override
  String get day => 'День';

  @override
  String get applicationUsageDetails => 'ДЕТАЛИ ИСПОЛЬЗОВАНИЯ ПРИЛОЖЕНИЙ';

  @override
  String get totalApps => 'Всего Приложений:';

  @override
  String get productiveApps => 'Продуктивных Приложений:';

  @override
  String get rank => 'Место';

  @override
  String get application => 'Приложение';

  @override
  String get time => 'Время';

  @override
  String get percentOfTotal => '% от Общего';

  @override
  String get type => 'Тип';

  @override
  String get usageLevel => 'Уровень Использования';

  @override
  String get leisure => 'Досуг';

  @override
  String get usageLevelVeryHigh => 'Очень Высокий ||||||||';

  @override
  String get usageLevelHigh => 'Высокий ||||||';

  @override
  String get usageLevelMedium => 'Средний ||||';

  @override
  String get usageLevelLow => 'Низкий ||';

  @override
  String get keyInsightsTitle => 'КЛЮЧЕВЫЕ ИНСАЙТЫ И РЕКОМЕНДАЦИИ';

  @override
  String get personalizedRecommendations => 'ПЕРСОНАЛЬНЫЕ РЕКОМЕНДАЦИИ';

  @override
  String insightHighDailyUsage(String hours) {
    return 'Высокое Ежедневное Использование: Вы используете в среднем $hours часов в день экранного времени';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return 'Низкое Ежедневное Использование: Вы используете в среднем $hours часов в день - отличный баланс!';
  }

  @override
  String insightModerateUsage(String hours) {
    return 'Умеренное Использование: В среднем $hours часов экранного времени в день';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return 'Отличная Продуктивность: $percentage% вашего экранного времени - продуктивная работа!';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return 'Хорошая Продуктивность: $percentage% вашего экранного времени продуктивно';
  }

  @override
  String insightLowProductivity(String percentage) {
    return 'Предупреждение о Низкой Продуктивности: Только $percentage% экранного времени продуктивно';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return 'Сессии Фокусировки: Завершено $count сессий (в среднем $avgPerDay в день)';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return 'Отличная Привычка Фокусировки: Вы создали потрясающую рутину с $count завершёнными сессиями!';
  }

  @override
  String get insightNoFocusSessions =>
      'Нет Сессий Фокусировки: Рассмотрите использование режима фокусировки для повышения продуктивности';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'Тренд Экранного Времени: Ваше использование $direction на $percentage% по сравнению с предыдущим периодом';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return 'Тренд Продуктивного Времени: Ваше продуктивное время $direction на $percentage% по сравнению с предыдущим периодом';
  }

  @override
  String get directionIncreased => 'увеличилось';

  @override
  String get directionDecreased => 'уменьшилось';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'Топ Категория: $category доминирует с $percentage% вашего общего времени';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return 'Самое Используемое Приложение: $appName занимает $percentage% вашего времени ($duration)';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return 'Использование Значительно Различается: $highDay имел в ${multiplier}x больше использования чем $lowDay';
  }

  @override
  String get insightNoInsights => 'Значительные инсайты недоступны';

  @override
  String get recScheduleFocusSessions =>
      'Попробуйте планировать больше сессий фокусировки в течение дня для повышения продуктивности';

  @override
  String get recSetAppLimits =>
      'Рассмотрите установку лимитов на развлекательные приложения';

  @override
  String get recAimForFocusSessions =>
      'Стремитесь к минимум 1-2 сессиям фокусировки в день для формирования постоянной привычки';

  @override
  String get recTakeBreaks =>
      'Ваше ежедневное экранное время довольно высокое. Попробуйте делать регулярные перерывы по правилу 20-20-20';

  @override
  String get recSetDailyGoals =>
      'Рассмотрите установку ежедневных целей экранного времени для постепенного снижения использования';

  @override
  String get recBalanceEntertainment =>
      'Развлекательные приложения занимают большую часть вашего времени. Рассмотрите баланс с более продуктивными занятиями';

  @override
  String get recReviewUsagePatterns =>
      'Ваше экранное время значительно увеличилось. Пересмотрите паттерны использования и установите границы';

  @override
  String get recScheduleFocusedWork =>
      'Ваше продуктивное время уменьшилось. Попробуйте планировать блоки сфокусированной работы в календаре';

  @override
  String get recKeepUpGreatWork =>
      'Продолжайте в том же духе! Ваши привычки экранного времени выглядят здоровыми';

  @override
  String get recContinueFocusSessions =>
      'Продолжайте использовать сессии фокусировки для поддержания продуктивности';

  @override
  String get sheetSummary => 'Сводка';

  @override
  String get sheetDailyBreakdown => 'Ежедневная Разбивка';

  @override
  String get sheetApps => 'Приложения';

  @override
  String get sheetInsights => 'Инсайты';

  @override
  String get statusHeader => 'Статус';

  @override
  String workSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рабочих сессий',
      few: '$count рабочие сессии',
      one: '$count рабочая сессия',
    );
    return '$_temp0';
  }

  @override
  String get complete => 'Завершено';

  @override
  String get inProgress => 'В процессе';

  @override
  String get workTime => 'Рабочее время';

  @override
  String get breakTime => 'Время перерыва';

  @override
  String get phasesCompleted => 'Завершено фаз';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours ч';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes мин';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сессий',
      few: '$count сессии',
      one: '$count сессия',
    );
    return '$_temp0';
  }

  @override
  String get workPhases => 'Рабочие фазы';

  @override
  String get averageLength => 'Средняя длина';

  @override
  String get mostProductive => 'Самый продуктивный';

  @override
  String get work => 'Работа';

  @override
  String get breaks => 'Перерывы';

  @override
  String get none => 'Нет';

  @override
  String minuteShortFormat(String minutes) {
    return '$minutesм';
  }

  @override
  String get importTheme => 'Импорт темы';

  @override
  String get exportTheme => 'Экспорт темы';

  @override
  String get import => 'Импорт';

  @override
  String get export => 'Экспорт';

  @override
  String get chooseExportMethod => 'Выберите способ экспорта темы:';

  @override
  String get saveAsFile => 'Сохранить как файл';

  @override
  String get saveThemeAsJSONFile =>
      'Сохранить тему как JSON-файл на устройство';

  @override
  String get copyToClipboard => 'Копировать в буфер обмена';

  @override
  String get copyThemeJSONToClipboard =>
      'Копировать данные темы в буфер обмена';

  @override
  String get share => 'Поделиться';

  @override
  String get shareThemeViaSystemSheet =>
      'Поделиться темой через системное меню';

  @override
  String get chooseImportMethod => 'Выберите способ импорта темы:';

  @override
  String get loadFromFile => 'Загрузить из файла';

  @override
  String get selectJSONFileFromDevice =>
      'Выберите JSON-файл темы с вашего устройства';

  @override
  String get pasteFromClipboard => 'Вставить из буфера обмена';

  @override
  String get importFromClipboardJSON =>
      'Импортировать тему из JSON-данных буфера обмена';

  @override
  String get importFromFile => 'Импортировать тему из файла';

  @override
  String get clipboardImportTitle => 'Импорт из буфера обмена';

  @override
  String get clipboardImportDescription =>
      'Вставьте или отредактируйте данные JSON темы ниже:';

  @override
  String get clipboardImportPlaceholder => 'Вставьте JSON темы сюда...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'Не удалось загрузить буфер обмена: $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject => 'Ожидался объект JSON';

  @override
  String clipboardImportErrorMissingField(String field) {
    return 'Отсутствует обязательное поле: $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'Неверный формат JSON';

  @override
  String get clipboardImportValidData => 'Данные темы верны';

  @override
  String get themeCreatedSuccessfully => 'Тема успешно создана!';

  @override
  String get themeUpdatedSuccessfully => 'Тема успешно обновлена!';

  @override
  String get themeDeletedSuccessfully => 'Тема успешно удалена!';

  @override
  String get themeExportedSuccessfully => 'Тема успешно экспортирована!';

  @override
  String get themeCopiedToClipboard => 'Тема скопирована в буфер обмена!';

  @override
  String themeImportedSuccessfully(String themeName) {
    return 'Тема «$themeName» успешно импортирована!';
  }

  @override
  String get noThemeDataFound => 'Данные темы не найдены';

  @override
  String get invalidThemeFormat =>
      'Неверный формат темы. Пожалуйста, проверьте данные JSON.';

  @override
  String get trackingModeTitle => 'Режим отслеживания';

  @override
  String get trackingModeDescription =>
      'Выберите способ отслеживания использования приложения';

  @override
  String get trackingModePolling => 'Стандартный (Низкое потребление)';

  @override
  String get trackingModePrecise => 'Точный (Высокая точность)';

  @override
  String get trackingModePollingHint =>
      'Проверяет каждую минуту - меньше ресурсов';

  @override
  String get trackingModePreciseHint =>
      'Отслеживание в реальном времени - выше точность, больше ресурсов';

  @override
  String get trackingModeChangeError =>
      'Не удалось изменить режим отслеживания. Пожалуйста, попробуйте снова.';

  @override
  String get errorTitle => 'Ошибка';

  @override
  String get monitorKeyboardTitle => 'Отслеживать Клавиатуру';

  @override
  String get monitorKeyboardDescription =>
      'Отслеживать активность клавиатуры для обнаружения присутствия пользователя';

  @override
  String get changelogWhatsNew => 'Что нового';

  @override
  String changelogReleasedOn(String date) {
    return 'Выпущено $date';
  }

  @override
  String get changelogNoContent => 'Для этой версии нет списка изменений.';

  @override
  String get changelogUnableToLoad => 'Не удалось загрузить список изменений';

  @override
  String get changelogErrorDescription =>
      'Не удалось получить список изменений для этой версии. Проверьте подключение к интернету или посетите страницу релизов на GitHub.';

  @override
  String get allTracking => 'Все приложения';

  @override
  String get notTracking => 'Не отслеживаемые';

  @override
  String get allVisibility => 'Все';

  @override
  String get visible => 'Видимые';

  @override
  String get hidden => 'Скрытые';

  @override
  String get todaysLimitUsage => 'Использование лимита за сегодня';

  @override
  String get thisWeekAtAGlance => 'Обзор этой недели';

  @override
  String get hourlyActivityHeatmap => 'Тепловая карта активности по часам';

  @override
  String get productivityScore => 'Оценка продуктивности';

  @override
  String get streaks => 'Серии';

  @override
  String get weekOverWeek => 'По сравнению с прошлой неделей';

  @override
  String get sameAsLastWeek => 'Как на прошлой неделе';

  @override
  String moreUsageThanLastWeek(String percent) {
    return 'На $percent% больше, чем на прошлой неделе';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return 'На $percent% меньше, чем на прошлой неделе';
  }

  @override
  String limitExceededBy(String duration) {
    return 'Лимит превышен на $duration';
  }

  @override
  String timeRemaining(String duration) {
    return 'Осталось $duration';
  }

  @override
  String get totalSessions => 'Всего сессий';

  @override
  String get avgSession => 'Средняя сессия';

  @override
  String get mostActive => 'Наиболее активный';

  @override
  String get peakUsage => 'Пиковое использование';

  @override
  String get dailyAverage => 'Среднее за день';

  @override
  String get daysUsedInARow => 'Дней использования подряд';

  @override
  String get daysSingular => 'день';

  @override
  String get daysPlural => 'дней';

  @override
  String get daysOverLimitInARow => 'Дней подряд с превышением лимита';

  @override
  String get withinLimitAllWeek => 'В пределах лимита всю неделю';

  @override
  String get productivityScoreGreat => 'Отлично';

  @override
  String get productivityScoreModerate => 'Умеренно';

  @override
  String get productivityScoreNeedsAttention => 'Требует внимания';

  @override
  String get productiveAppMotivation => 'Продуктивное приложение — так держать';

  @override
  String get nonProductiveAppSuggestion =>
      'Непродуктивное — рассмотрите сокращение';

  @override
  String get legendUsage => 'Использование';

  @override
  String get legendAverage => 'Среднее';

  @override
  String get legendLimit => 'Лимит';

  @override
  String get chartPeak => 'Пик';

  @override
  String overLimitBy(String duration) {
    return '+$duration сверх лимита';
  }

  @override
  String get noData => 'Нет данных';

  @override
  String get yesterday => 'Вчера';

  @override
  String get changelog => 'Журнал изменений';

  @override
  String get exportingLabel => 'Экспортируется...';

  @override
  String get exportExcelLabel => 'Экспорт в Excel';

  @override
  String get dailyResetTimeTitle => 'Время ежедневного сброса';

  @override
  String get dailyResetTimeDescription =>
      'Установите время, когда счетчик времени экрана сбрасывается для нового дня.';

  @override
  String narrativeTodaySpent(String timeStr) {
    return 'Сегодня вы провели за компьютером $timeStr.';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return 'Самый продуктивный период: $start – $end.';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'сессий',
      one: 'сессию',
    );
    return 'Вы завершили $focusSessions фокус-$_temp0 общей длительностью $fsMinutes мин.';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return 'Вы проверяли $topAppName $topAppOpenCount раз(а), но ненадолго.';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'сессий',
      one: 'сессию',
    );
    return 'Большую часть времени в $topAppName вы провели всего за $topAppOpenCount $_temp0.';
  }

  @override
  String get narrativeToneSolid => 'Отличный день.';

  @override
  String get narrativeToneDecent => 'Хороший прогресс.';

  @override
  String get narrativeToneLight => 'Легкий день — в этом нет ничего плохого.';

  @override
  String get narrativeToneImprove => 'Завтра можно лучше.';

  @override
  String get habitDnaTitle => 'ДНК ваших привычек';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '$daysAnalyzed дн. анализа';
  }

  @override
  String get habitDnaChronotype => 'Хронотип';

  @override
  String get habitDnaWorkStyle => 'Стиль работы';

  @override
  String get habitDnaPeakFocus => 'Пик концентрации';

  @override
  String get habitDnaAvgSession => 'Средняя сессия';

  @override
  String get habitDnaBestDay => 'Лучший день';

  @override
  String get habitDnaRoughDay => 'Тяжелый день';

  @override
  String habitDnaKryptonite(String appName) {
    return 'Главное отвлечение: $appName';
  }

  @override
  String get chronotypeMorning => 'Жаворонок';

  @override
  String get chronotypeAfternoon => 'Дневной пик';

  @override
  String get chronotypeNight => 'Сова';

  @override
  String get chronotypeMixed => 'Смешанный';

  @override
  String get workStyleDeep => 'Глубокая работа';

  @override
  String get workStyleSwitcher => 'Многозадачность';

  @override
  String get workStyleBalanced => 'Сбалансированный';

  @override
  String timeFormatAm(int hour) {
    return '$hour ДП';
  }

  @override
  String timeFormatPm(int hour) {
    return '$hour ПП';
  }

  @override
  String get timeFormatMidnight => 'Полночь';

  @override
  String get timeFormatNoon => 'Полдень';

  @override
  String get weeklyStoryTitle => 'На этой неделе';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return 'Неделя $weekNumber';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return 'Неделя $weekNumber — пока $timeStr у экрана.';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return 'Вы сэкономили $diff по сравнению с Неделей 1.';
  }

  @override
  String weeklyStoryUp(String diff) {
    return 'Экранное время выросло на $diff по сравнению с Неделей 1.';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'Всё еще работаем над: $timeLabel в $worstCat.';
  }

  @override
  String get weekdayNameMonday => 'Понедельник';

  @override
  String get weekdayNameTuesday => 'Вторник';

  @override
  String get weekdayNameWednesday => 'Среда';

  @override
  String get weekdayNameThursday => 'Четверг';

  @override
  String get weekdayNameFriday => 'Пятница';

  @override
  String get weekdayNameSaturday => 'Суббота';

  @override
  String get weekdayNameSunday => 'Воскресенье';

  @override
  String get weekdayNameUnknown => 'этот день';

  @override
  String get browserTitle => 'Браузер';

  @override
  String get browserWebsiteTracking => 'Отслеживание сайтов';

  @override
  String get browserSubtitle =>
      'Отслеживайте и управляйте использованием сайтов';

  @override
  String get browserToday => 'Сегодня';

  @override
  String get browserSites => 'Сайты';

  @override
  String get browserSevenDayActivity => 'Активность за 7 дней';

  @override
  String get browserExtensionSettings => 'Настройки расширения';

  @override
  String get browserSyncing => 'Синхронизация';

  @override
  String get browserTabOverview => 'Обзор';

  @override
  String get browserTabWebsites => 'Сайты';

  @override
  String get browserTabCategories => 'Категории';

  @override
  String get browserTabLimits => 'Лимиты';

  @override
  String get browserTabHistory => 'История';

  @override
  String get browserHistoryTitle => 'Недельный обзор';

  @override
  String get browserHistorySubtitle => 'Время в браузере за последние 7 дней';

  @override
  String get browserHistoryNoData => 'Данных о браузере пока нет';

  @override
  String get browserHistoryAvgPerDay => 'Ср. / день';

  @override
  String get browserHistoryPeakDay => 'Пиковый день';

  @override
  String get browserHistoryTotalWeek => 'Всего за неделю';

  @override
  String get browserHistoryTopSites => 'Топ сайтов за неделю';

  @override
  String get browserTodayWebTime => 'Время в интернете сегодня';

  @override
  String get browserSitesVisited => 'Посещённых сайтов';

  @override
  String get browserPageVisits => 'Просмотров страниц';

  @override
  String get browserTopSitesToday => 'Топ сайтов сегодня';

  @override
  String get browserViewAll => 'Показать все →';

  @override
  String get browserNoWebActivityTitle => 'Нет активности в интернете сегодня';

  @override
  String get browserNoActivityWebSubtitle =>
      'Откройте браузер, чтобы начать отслеживание';

  @override
  String get browserNoActivityDesktopSubtitle =>
      'Установите расширение браузера для начала отслеживания';

  @override
  String get browserNoCategoriesTitle => 'Категорий пока нет';

  @override
  String get browserNoCategoriesSubtitle =>
      'Категории появятся после отслеживания сайтов';

  @override
  String get browserByCategory => 'По категориям';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count посещений',
      one: '1 посещение',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'Поиск сайта или домена…';

  @override
  String get browserFilterAllTracking => 'Все отслеживания';

  @override
  String get browserFilterTracked => 'Отслеживается';

  @override
  String get browserFilterUntracked => 'Не отслеживается';

  @override
  String get browserFilterAllTypes => 'Все типы';

  @override
  String get browserFilterUnproductive => 'Непродуктивные';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сайтов',
      one: '1 сайт',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'Домен';

  @override
  String get browserColumnTimeToday => 'Время сегодня';

  @override
  String get browserColumnVisits => 'Посещения';

  @override
  String get browserColumnTracking => 'Отслеживание';

  @override
  String get browserNoWebsitesTitle => 'Сайты не найдены';

  @override
  String get browserNoWebsitesWebSubtitle =>
      'Откройте браузер — ваши сайты появятся здесь.';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'Попробуйте изменить фильтры или подождите,\nпока расширение синхронизирует данные.';

  @override
  String get browserTimeDistribution => 'Распределение времени';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сайтов',
      one: '1 сайт',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => 'Активные лимиты';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сайтов с дневными лимитами',
      one: '1 сайт с дневным лимитом',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => 'Лимиты не установлены';

  @override
  String get browserNoLimitsSubtitle => 'Установите дневные лимиты ниже';

  @override
  String get browserAllWebsites => 'Все сайты';

  @override
  String get browserAllWebsitesSubtitle =>
      'Нажмите на сайт, чтобы установить или изменить дневной лимит';

  @override
  String get browserAllSitesHaveLimits => 'Все сайты имеют лимиты';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return 'Показать ещё $count (осталось $remaining)';
  }

  @override
  String get browserNoWebsitesTrackedTitle => 'Сайтов пока не отслеживается';

  @override
  String get browserNoWebsitesTrackedWebSubtitle =>
      'Откройте браузер, чтобы увидеть свои сайты здесь';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      'Установите расширение и начните browsing для старта';

  @override
  String browserDailyLimitDialog(String domain) {
    return 'Дневной лимит – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc =>
      'Установите, сколько времени в день можно посещать этот сайт.';

  @override
  String get browserHours => 'Часы';

  @override
  String get browserRemoveLimit => 'Удалить лимит';

  @override
  String browserTimeUsed(String time) {
    return '$time использовано';
  }

  @override
  String get browserSetLimit => 'Установить лимит';

  @override
  String get browserExtensionMode => 'Режим расширения';

  @override
  String get browserDesktopAppUrl => 'URL десктопного приложения';

  @override
  String get browserDesktopAppUrlDesc =>
      'URL, по которому десктопное приложение Scolect запускает локальный сервер.';

  @override
  String get browserAbout => 'О приложении';

  @override
  String get browserAboutExtension => 'Расширение';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'Версия';

  @override
  String get browserAboutStorage => 'Хранилище';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => 'История';

  @override
  String get browserAboutHistoryValue => 'Хранится 30 дней';

  @override
  String get browserConnectedBrowsers => 'Подключённые браузеры';

  @override
  String get browserConnectedBrowsersDesc =>
      'Браузеры, которые синхронизировали данные о сайтах с этим настольным приложением. Переименуйте их для удобства или удалите те, которыми больше не пользуетесь.';

  @override
  String get browserConnectedBrowsersEmpty =>
      'Пока нет подключённых браузеров.';

  @override
  String get browserSourceAllBrowsers => 'Все браузеры';

  @override
  String browserSourceDefaultName(int index) {
    return 'Браузер $index';
  }

  @override
  String get browserSourceLastSeen => 'Последний раз замечен';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return '$days дн. назад';
  }

  @override
  String get browserRenameDialogTitle => 'Переименовать браузер';

  @override
  String get browserSourcePingTooltip => 'Найти / Пинговать браузер';

  @override
  String browserSourcePingSent(String name) {
    return 'Пинг отправлен в $name';
  }

  @override
  String get browserSourceRemoveTitle => 'Удалить браузер?';

  @override
  String browserSourceRemoveConfirm(String name) {
    return 'Удалить «$name» из подключённых браузеров? История использования сохранится, но для повторной синхронизации потребуется переподключение.';
  }

  @override
  String get browserLimitsScopeTitle => 'Область действия ограничений сайтов';

  @override
  String get browserLimitsScopeSubtitle =>
      'Выберите, действуют ли ограничения сайтов и отслеживание для каждого профиля браузера или глобально во всех браузерах.';

  @override
  String get browserLimitsScopeScoped =>
      'Для каждого профиля браузера (отдельно)';

  @override
  String get browserLimitsScopeScopedDesc =>
      'Ограничения применяются только к тому профилю браузера, в котором они были настроены.';

  @override
  String get browserLimitsScopeGlobal => 'Глобально (для всех браузеров)';

  @override
  String get browserLimitsScopeGlobalDesc =>
      'Ограничения применяются суммарно ко всем подключенным браузерам.';

  @override
  String get browserSourceRemoveAction => 'Удалить';

  @override
  String get browserDangerZone => 'Опасная зона';

  @override
  String get browserClearDataTitle => 'Очистить все данные сайтов';

  @override
  String get browserClearDataDesc =>
      'Навсегда удаляет всю историю отслеживаемых сайтов. Это действие нельзя отменить.';

  @override
  String get browserClearDataButton => 'Очистить данные';

  @override
  String get browserAreYouSure => 'Вы уверены?';

  @override
  String get browserYesDelete => 'Да, удалить';

  @override
  String get browserDesktopUrlSaved => 'URL десктопа сохранён';

  @override
  String get browserDataCleared => 'Все данные сайтов очищены';

  @override
  String get browserTrackingActive => 'Отслеживание активно';

  @override
  String get browserTrackingActiveDesc =>
      'Ваша активность в браузере отслеживается и\nсинхронизируется с десктопным приложением Scolect.';

  @override
  String get browserConnectedToDesktop => 'Подключено к Scolect Desktop';

  @override
  String get browserDesktopNotReachable => 'Scolect Desktop недоступен';

  @override
  String get browserRefreshSyncStatus => 'Обновить статус синхронизации';

  @override
  String get browserSwitchToStandalone => 'Переключиться в автономный режим →';

  @override
  String get browserSetupTitle => 'Подключить расширение браузера';

  @override
  String get browserSetupSubtitle =>
      'Включите локальный сервер, чтобы расширение браузера Scolect могло синхронизировать вашу веб-активность с десктопным приложением.';

  @override
  String get browserSetupEnableServer => 'Включить сервер расширения';

  @override
  String browserSetupServerRunning(int port) {
    return 'Сервер работает · порт $port';
  }

  @override
  String get browserSetupServerOff => 'Сервер отключён';

  @override
  String get browserSetupStep1 =>
      'Включите сервер с помощью переключателя выше';

  @override
  String get browserSetupStep2 =>
      'Установите расширение Scolect в свой браузер';

  @override
  String get browserSetupStep3 => 'Откройте браузер и зайдите на любой сайт';

  @override
  String get browserSetupStep4 => 'Веб-активность появится здесь автоматически';

  @override
  String get browserSetupHowTo => 'Как начать';

  @override
  String get browserSetupServerActive => 'Сервер активен';

  @override
  String get browserSetupServerActiveDesc =>
      'Ваше расширение браузера теперь может подключиться и синхронизировать данные.';

  @override
  String get browserSyncedJustNow => 'Синхронизировано только что';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return 'Синхронизировано $minutes мин. назад';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return 'Синхронизировано $hours ч. назад';
  }

  @override
  String get browserNeverSynced => 'Ещё не синхронизировано';

  @override
  String get browserSyncStalled =>
      'Синхронизация приостановлена — проверьте расширение';

  @override
  String get browserServerPort => 'Порт сервера';

  @override
  String get browserServerPortDesc =>
      'Порт, который прослушивает локальный сервер. Измените, если порт 46000 уже занят.';

  @override
  String get browserServerPortSaved =>
      'Порт обновлён — расширение переподключается';

  @override
  String get browserServerPortInvalid => 'Введите порт от 1024 до 65535';

  @override
  String get browserServerBindFailed =>
      'Не удалось запустить сервер — возможно, этот порт уже используется';

  @override
  String get browserDisableServer => 'Отключить сервер расширения';

  @override
  String get browserDesktopClearDataTitle => 'Удалить данные браузера';

  @override
  String get browserDesktopClearDataDescription =>
      'Удаляет всю историю посещений сайтов и настройки, синхронизированные из расширения браузера. Данные отслеживания нативных приложений не пострадают.';

  @override
  String get browserDesktopClearDataButtonLabel => 'Удалить данные браузера';

  @override
  String get browserDesktopClearDataDialogTitle => 'Удалить данные браузера?';

  @override
  String get browserDesktopClearDataDialogContent =>
      'Это приведёт к безвозвратному удалению всей истории посещений сайтов и настроек сайтов, синхронизированных из расширения браузера. Данные отслеживания нативных приложений не пострадают. Восстановить эти данные будет невозможно. Продолжить?';

  @override
  String get browserEditSiteName => 'Изменить отображаемое имя';

  @override
  String get browserSiteNameHint => 'Отображаемое имя (например, YouTube)';

  @override
  String get browserNoDataYet => 'Данных пока нет';

  @override
  String get browserNoProductiveSites => 'Нет продуктивных сайтов';

  @override
  String get browserDays => 'дней';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% Продуктивно';
  }

  @override
  String browserLimitsBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лимитов',
      many: '$count лимитов',
      few: '$count лимита',
      one: '1 лимит',
    );
    return '$_temp0';
  }

  @override
  String get browserTopFocus => 'Главный фокус';

  @override
  String get browserLimitsHealth => 'Состояние лимитов';

  @override
  String get browserAllRespected => 'Все в норме';

  @override
  String browserLimitsExceeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count превышено',
      many: '$count превышено',
      few: '$count превышено',
      one: '1 превышен',
    );
    return '$_temp0';
  }

  @override
  String browserLimitsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активных лимитов',
      many: '$count активных лимитов',
      few: '$count активных лимита',
      one: '1 активный лимит',
    );
    return '$_temp0';
  }

  @override
  String get browserCategoryShare => 'Доля категорий';

  @override
  String get browserProductiveTime => 'Продуктивное время';

  @override
  String get browserColumnDailyLimit => 'Дневной лимит';

  @override
  String get browserDistracting => 'Отвлекающий';

  @override
  String get browserClassification => 'Классификация';

  @override
  String get browserPageSessions => 'Сессии страниц';

  @override
  String get browserTotalTimeToday => 'Всего времени сегодня';

  @override
  String get browserOpenInBrowser => 'Открыть в браузере';

  @override
  String get browserEditDailyLimit => 'Изменить лимит';

  @override
  String get browserSetDailyLimit => 'Установить дневной лимит';

  @override
  String get browserRecommendedLimits => 'Рекомендуемые лимиты';

  @override
  String get browserRecommendedLimitsDesc =>
      'Высокая активность сегодня на сайтах без ограничений';

  @override
  String get browserSetOneHourLimit => 'Установить 1ч лимит';

  @override
  String get browserCustom => 'Свой';

  @override
  String get browserPeriodTotal => 'Всего за период';

  @override
  String get browserActiveDays => 'Активные дни';

  @override
  String get browserDayInspector => 'Инспектор дня';

  @override
  String get browserDayInspectorPrompt =>
      'Нажмите на столбец графика, чтобы просмотреть сайты за этот день.';

  @override
  String browserVsAverage(String percent) {
    return '$percent% от среднего';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return 'Популярные сайты за $date';
  }

  @override
  String get browserLast7Days => '7 дней';

  @override
  String get browserLast14Days => '14 дней';

  @override
  String get browserLast30Days => '30 дней';

  @override
  String get browserLimitsExtensionInfo =>
      'Лимиты браузера контролируются расширением Chrome';

  @override
  String get browserLimitsExtensionInfoDesc =>
      'При достижении дневного лимита расширение автоматически блокирует доступ к этому домену в браузере.';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return 'Всего за 7 дн: $time · $visits посещений';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      'Для всех отслеживаемых сайтов настроены активные лимиты.';

  @override
  String get browserActiveLimitsHealthSafe =>
      'Все лимиты находятся в безопасных пределах.';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сайтов превысили дневной лимит!',
      many: '$count сайтов превысили дневной лимит!',
      few: '$count сайта превысили дневной лимит!',
      one: '1 сайт превысил дневной лимит!',
    );
    return '$_temp0';
  }

  @override
  String browserShareOfWeb(int percent) {
    return '$percent% от сети';
  }

  @override
  String get browserLimitEnforced => 'Лимит действует';

  @override
  String get browserClickToSetLimitPrompt => 'Нажмите, чтобы установить лимит';

  @override
  String get webExportDataDescription =>
      'Скачать все данные расширения в виде резервного файла JSON';

  @override
  String get webImportDataDescription =>
      'Восстановить данные расширения из ранее экспортированного файла JSON';

  @override
  String get webExportSuccessTitle => 'Экспорт завершен успешно';

  @override
  String get webExportSuccessMessage =>
      'Ваши данные загружены в виде файла JSON.';

  @override
  String get webImportSuccessTitle => 'Импорт завершен успешно';

  @override
  String webImportSuccessMessage(int count) {
    return 'Восстановлено ключей хранилища: $count.';
  }

  @override
  String get webImportConfirmTitle => 'Восстановить из резервной копии?';

  @override
  String get webImportConfirmMessage =>
      'Это действие перезапишет текущие данные вашего расширения содержимым резервного файла. Существующие данные для восстановленных ключей будут заменены.';

  @override
  String get webImportConfirmButton => 'Восстановить';

  @override
  String get blockOverlayBadge => 'Scolect Экранное время';

  @override
  String get blockOverlayTitle => 'Дневной лимит достигнут';

  @override
  String get blockOverlayTimeSpent => 'Время использования';

  @override
  String get blockOverlayDailyLimit => 'Дневной лимит';

  @override
  String get blockOverlayVisitsToday => 'Посещений сегодня';

  @override
  String get blockOverlayResetsIn => 'Сброс через';

  @override
  String get blockOverlayGoBack => 'Назад';

  @override
  String get blockOverlayOpenDashboard => 'Открыть панель';

  @override
  String get blockOverlayUnblockToday => 'Разблокировать на сегодня';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return 'Введите $siteName, чтобы разблокировать до конца дня:';
  }

  @override
  String get blockOverlayUnblockButton => 'Разблокировать';

  @override
  String get blockOverlayFooter => 'Scolect · трекер экранного времени';

  @override
  String get markAsPrivate => 'Личное';

  @override
  String get privateModeUnlockTitle => 'Разблокировать приватный режим';

  @override
  String get privateModePasswordPlaceholder => 'Пароль';

  @override
  String get privateModeConfirmPasswordPlaceholder => 'Подтвердите пароль';

  @override
  String get privateModeIncorrectPassword => 'Неверный пароль';

  @override
  String get privateModeUnlockAction => 'Разблокировать';

  @override
  String get privateModeShowAction => 'Показать скрытые';

  @override
  String get privateModeHideAction => 'Скрыть личные';

  @override
  String get privateModeLockHint =>
      'Нажмите правой кнопкой мыши, чтобы заблокировать сейчас';

  @override
  String get privateModeShowOnlyDescription =>
      'Показывать только приложения и сайты, помеченные как личные, вместо обычного вида. Также доступно в заголовке окна.';

  @override
  String get privateModeSectionTitle => 'Приватный режим';

  @override
  String get privateModeSetPasswordTitle => 'Установить пароль';

  @override
  String get privateModeChangePasswordTitle => 'Изменить пароль';

  @override
  String get privateModePasswordDescription =>
      'Установите пароль, чтобы скрыть приложения и сайты, отмеченные как личные, до момента разблокировки.';

  @override
  String get privateModeSetPasswordAction => 'Установить пароль';

  @override
  String get privateModeChangePasswordAction => 'Изменить пароль';

  @override
  String get privateModePasswordEmpty => 'Пароль не может быть пустым';

  @override
  String get privateModePasswordMismatch => 'Пароли не совпадают';

  @override
  String get privateModeIncludeInTotalsTitle =>
      'Учитывать личные элементы в итогах';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'Если включено, скрытые приложения и сайты по-прежнему учитываются в общей суточной статистике.';

  @override
  String get privateModeSessionTimeoutTitle => 'Автоблокировка через';

  @override
  String get privateModeSessionTimeoutDescription =>
      'Приватный режим автоматически блокируется через указанное количество минут.';

  @override
  String get privateModeResetPasswordTitle => 'Сбросить пароль';

  @override
  String get privateModeResetPasswordDescription =>
      'Сбрасывает пароль приватного режима. Ранее скрытые элементы останутся недоступными, пока вы не зададите новый пароль — восстановление пароля невозможно.';

  @override
  String get privateModeResetPasswordAction => 'Сбросить пароль';

  @override
  String get privateModeForgotPassword => 'Забыли пароль?';

  @override
  String get privateModeRecoveryTitle => 'Восстановление личного режима';

  @override
  String get privateModeRecoveryTabBackupCode => 'Резервный код';

  @override
  String get privateModeRecoveryTabSecurityQuestion => 'Контрольный вопрос';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => 'Ваш ответ';

  @override
  String get privateModeRecoveryIncorrect =>
      'Не совпадает. Пожалуйста, попробуйте еще раз.';

  @override
  String get privateModeRecoverySuccessTitle => 'Личность подтверждена';

  @override
  String get privateModeRecoverySuccessDescription =>
      'Старый пароль сброшен. Установите новый пароль для продолжения — вы также получите новый резервный код и контрольный вопрос.';

  @override
  String get privateModeSetupRecoveryTitle => 'Настройка восстановления';

  @override
  String get privateModeBackupCodeGeneratedTitle => 'Ваш резервный код';

  @override
  String get privateModeBackupCodeWarning =>
      'Сохраните этот код в надежном месте. Он отображается только один раз и понадобится вам, если вы забудете пароль.';

  @override
  String get privateModeCopyBackupCode => 'Копировать';

  @override
  String get privateModeBackupCodeCopied => 'Резервный код скопирован';

  @override
  String get privateModeDownloadBackupCode => 'Скачать';

  @override
  String get privateModeSecurityQuestionLabel => 'Контрольный вопрос';

  @override
  String get privateModeSecurityAnswerLabel => 'Ваш ответ';

  @override
  String get privateModeSecurityQuestionCustomOption =>
      'Написать свой собственный вопрос…';

  @override
  String get privateModeChooseSecurityQuestion => 'Выберите контрольный вопрос';

  @override
  String get privateModeSecurityAnswerEmpty => 'Ответ не может быть пустым';

  @override
  String get privateModeIveSavedThis => 'Я сохранил этот резервный код';

  @override
  String get privateModeRecoveryOptionsTitle => 'Параметры восстановления';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'Создайте заново резервный код и контрольный вопрос без изменения пароля.';

  @override
  String get privateModeRegenerateRecoveryAction => 'Сгенерировать заново';

  @override
  String get privateModeQuestionPetName => 'Как звали вашего первого питомца?';

  @override
  String get privateModeQuestionBirthCity => 'В каком городе вы родились?';

  @override
  String get privateModeQuestionFirstSchool =>
      'Как называлась ваша первая школа?';

  @override
  String get privateModeQuestionMotherMaidenName =>
      'Какова девичья фамилия вашей матери?';

  @override
  String get privateModeQuestionFavoriteBook => 'Какая ваша любимая книга?';

  @override
  String get privateModeNotSetUpDescription =>
      'Настройте личный режим в Настройках, чтобы скрыть конфиденциальные приложения и сайты от повседневного просмотра.';

  @override
  String get privateModeGoToSettingsAction => 'Перейти в настройки';

  @override
  String get privateModeLockedDescription =>
      'Разблокируйте, чтобы просмотреть личные приложения и сайты.';

  @override
  String get privateModeUnlockedDescription =>
      'Приложения и сайты, помеченные вами как личные.';

  @override
  String get privateModeNoItemsDescription =>
      'Личные приложения или сайты пока не отслеживаются. Пометьте элемент как личный в его данных, чтобы увидеть его здесь.';

  @override
  String get privateModeItemsCount => 'Личные элементы';

  @override
  String get permissionBannerNotificationsDisabled => 'Уведомления отключены';

  @override
  String get permissionBannerSystemDesc =>
      'Включите уведомления в Системных настройках, чтобы получать оповещения о сеансах концентрации.';

  @override
  String get permissionBannerOpenSystemSettings =>
      'Открыть системные настройки';

  @override
  String get permissionBannerAppDesc =>
      'Включите уведомления в настройках приложения, чтобы получать оповещения о сеансах концентрации.';

  @override
  String get permissionBannerFocusDisabled =>
      'Уведомления концентрации отключены';

  @override
  String get permissionBannerFocusDesc =>
      'Включите уведомления режима концентрации в настройках, чтобы получать оповещения о сеансах.';

  @override
  String get topWebsites => 'Топ сайтов';

  @override
  String get noWebsitesTrackedYet => 'Сайты пока не отслеживаются';

  @override
  String get browserDetailBlockedTooltip =>
      'Дневной лимит исчерпан — сайт заблокирован';

  @override
  String get browserDetailTimeToday => 'Время сегодня';

  @override
  String get browserDetailVisitsToday => 'Посещений сегодня';

  @override
  String get browserDetailDailyLimit => 'Дневной лимит';

  @override
  String get browserChartLegendTime => 'Время';

  @override
  String get browserChartLegendVisits => 'Посещения';

  @override
  String get blockingBehaviorTitle => 'Поведение блокировки';

  @override
  String get blockingBehaviorNotificationOnlyTitle => 'Только уведомление';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      'Оповещать при достижении лимита, без других действий.';

  @override
  String get blockingBehaviorSoftBlockTitle => 'Мягкая блокировка';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'Выводит Scolect на передний план с возможностью свернуть, закрыть, отложить или разблокировать приложение.';

  @override
  String get blockingBehaviorHardBlockTitle => 'Жесткая блокировка';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'То же, что и мягкая блокировка, а также немедленно скрывает приложение с вашего экрана.';

  @override
  String get blockingBehaviorNudgeNote =>
      'Примечание: Блокировка — это напоминание, а не полный запрет. Вы по-прежнему можете открыть приложение из Dock или панели задач.';

  @override
  String get aboutUpdateChecking => 'Проверка...';

  @override
  String get aboutUpdateCheckButton => 'Проверить обновления';

  @override
  String get aboutUpdateCheckingProgress => 'Поиск обновлений...';

  @override
  String get aboutUpdateUpToDate => 'Установлена последняя версия';

  @override
  String get aboutUpdateFailed => 'Не удалось проверить обновления';

  @override
  String get aboutUpdateRetryPrompt =>
      'Нажмите \"Проверить обновления\", чтобы повторить попытку';

  @override
  String get aboutUpdateScheduled => 'Проверка обновлений запланирована';

  @override
  String get updatePromptTitle => 'Доступно обновление';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version готов к установке.';
  }

  @override
  String get updatePromptWhatsNew => 'Что нового';

  @override
  String get updatePromptUpdateNow => 'Обновить сейчас';

  @override
  String get updatePromptLater => 'Позже';

  @override
  String get updatePromptDontShowAgain =>
      'Не показывать до следующего обновления';

  @override
  String get aboutOpenSettingsFailed =>
      'Не удалось открыть системные настройки';

  @override
  String get onboardingWelcomeTitle => 'Добро пожаловать в Scolect';

  @override
  String get onboardingWelcomeDesc =>
      'Управляйте своим временем. Scolect бесшумно работает в фоновом режиме, отслеживая каждое приложение, каждый сеанс и каждую минуту.';

  @override
  String get onboardingEveryAppTitle => 'Каждое приложение — автоматически';

  @override
  String get onboardingEveryAppDesc =>
      'Scolect отслеживает активное приложение и тихо фиксирует время, проведенное в нем — никаких ручных таймеров.';

  @override
  String get onboardingSeeTimeTitle => 'Узнайте, куда уходит ваше время';

  @override
  String get onboardingSeeTimeDesc =>
      'Наглядные ежедневные и еженедельные отчеты мгновенно покажут самые популярные приложения, общее экранное время и тренды.';

  @override
  String get onboardingSmartLimitsTitle => 'Умные лимиты и оповещения';

  @override
  String get onboardingSmartLimitsDesc =>
      'Устанавливайте дневные лимиты для каждого приложения или общего времени. Получайте предупреждения до исчерпания лимита.';

  @override
  String get onboardingDeepFocusTitle => 'Режим глубокой концентрации';

  @override
  String get onboardingDeepFocusDesc =>
      'Блокируйте отвлекающие приложения во время сеансов Помодоро. Настраиваемые интервалы и звуки природы помогут погрузиться в работу.';

  @override
  String get onboardingTrackBrowserTitle => 'Отслеживайте и время в браузере';

  @override
  String get onboardingTrackBrowserDesc =>
      'Установите бесплатное расширение для браузера, чтобы отслеживать сайты, а не только приложения. Полная картина на одной панели.';

  @override
  String get onboardingAllSetTitle => 'Все готово к работе';

  @override
  String get onboardingAllSetDesc =>
      'Scolect готов к работе. Ваши данные хранятся исключительно на устройстве — полная конфиденциальность без отправки в облако.';

  @override
  String get onboardingGetStarted => 'Начать';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingGoToDashboard => 'Перейти в панель управления';

  @override
  String get onboardingWorksInBrowserTitle => 'Работает прямо в браузере';

  @override
  String get onboardingWorksInBrowserDesc =>
      'Автоматически отслеживайте веб-активность при просмотре сайтов. Приложение для компьютера не требуется.';

  @override
  String get onboardingUsageRightHereTitle =>
      'Статистика использования прямо здесь';

  @override
  String get onboardingUsageRightHereDesc =>
      'Просматривайте подробные отчеты о времени на сайтах с помощью понятных графиков за день и неделю.';

  @override
  String get onboardingSyncWithDesktopTitle =>
      'Синхронизация с приложением для ПК';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'Легко подключайтесь к приложению Scolect для ПК для объединенной аналитики программ и сайтов.';

  @override
  String get onboarding100PrivateTitle => '100% конфиденциальность';

  @override
  String get onboarding100PrivateDesc =>
      'Все данные отслеживания сохраняются локально в браузере и на вашем компьютере. Ничего не передается в облако.';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get extAccessSectionTitle => 'Доступ к расширениям браузера';

  @override
  String get extAccessRequireTitle => 'Требовать подтверждение для браузеров';

  @override
  String get extAccessRequireDescription =>
      'Необязательно. Если включено, каждое расширение браузера должно быть подтверждено здесь перед синхронизацией, чтобы другие программы на этом компьютере не могли отправлять данные в Scolect. Старые версии расширений подтвердить нельзя, и они перестанут синхронизироваться до обновления.';

  @override
  String get extAccessPendingTitle => 'Ожидание подтверждения';

  @override
  String get extAccessPendingDescription =>
      'Эти браузеры запросили синхронизацию со Scolect.';

  @override
  String get extAccessApprovedTitle => 'Подтвержденные браузеры';

  @override
  String get extAccessNoneApproved =>
      'Пока нет подтвержденных браузеров. Откройте расширение, и оно появится здесь.';

  @override
  String get extAccessApprove => 'Подтвердить';

  @override
  String get extAccessDeny => 'Отклонить';

  @override
  String get extAccessRevoke => 'Отозвать';

  @override
  String get extAccessUnknownBrowser => 'Неизвестный браузер';

  @override
  String get extAccessAllowDeniedAgain =>
      'Разрешить отклоненным браузерам повторный запрос';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Заблокировано $count несанкционированных попыток синхронизации с момента запуска',
      few:
          'Заблокировано $count несанкционированные попытки синхронизации с момента запуска',
      one:
          'Заблокирована 1 несанкционированная попытка синхронизации с момента запуска',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle =>
      'Браузер запрашивает синхронизацию со Scolect';

  @override
  String extAccessBannerBody(String name) {
    return '$name ожидает вашего подтверждения.';
  }

  @override
  String get pfTitle => 'Фильтры конфиденциальности';

  @override
  String get pfDescription =>
      'Исключайте выбранные приложения и сайты из отслеживаемых данных. Правила представляют собой регулярные выражения, сопоставляемые с названиями приложений и доменами сайтов. Уже записанная история не изменяется.';

  @override
  String get pfAddRule => 'Добавить правило';

  @override
  String get pfEditRule => 'Изменить правило';

  @override
  String get pfNoRules => 'Пока нет правил.';

  @override
  String get pfPatternLabel => 'Шаблон (регулярное выражение)';

  @override
  String get pfPatternHint => 'напр. bank|vault';

  @override
  String get pfAppliesTo => 'Применяется к';

  @override
  String get pfTargetApps => 'Приложения';

  @override
  String get pfTargetWebsites => 'Веб-сайты';

  @override
  String get pfTargetBoth => 'Приложения и веб-сайты';

  @override
  String get pfActionLabel => 'Действие';

  @override
  String get pfActionExclude => 'Не отслеживать';

  @override
  String get pfActionRedact => 'Отслеживать под другим именем';

  @override
  String get pfReplacementLabel => 'Имя для записи взамен';

  @override
  String get pfReplacementHint => 'Скрыто';

  @override
  String get pfErrorEmpty => 'Введите шаблон.';

  @override
  String get pfErrorInvalid => 'Это недопустимое регулярное выражение.';

  @override
  String get pfErrorTooLong =>
      'Шаблон слишком длинный (максимум 200 символов).';

  @override
  String get pfRuleSummaryExclude => 'Не отслеживается';

  @override
  String pfRuleSummaryRedact(String name) {
    return 'Записывается как \"$name\"';
  }

  @override
  String get crTitle => 'Правила категорий';

  @override
  String get crDescription =>
      'Автоматически сортируйте приложения по категориям. Первое совпавшее правило имеет приоритет над встроенным списком. Шаблоны представляют собой регулярные выражения, сопоставляемые с именем приложения.';

  @override
  String get crCategoryLabel => 'Категория';

  @override
  String get crCategoryHint => 'Выберите из списка или введите свою';

  @override
  String get crErrorCategory => 'Выберите категорию.';

  @override
  String get crApplyExisting => 'Применить к существующим приложениям';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложений перекатегоризировано',
      few: '$count приложения перекатегоризировано',
      one: '1 приложение перекатегоризировано',
      zero: 'Изменения в приложениях не потребовались',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => 'Переместить вверх';

  @override
  String get crMoveDown => 'Переместить вниз';

  @override
  String get crHintTitle => 'Большая часть вашего времени без категории';

  @override
  String crHintBody(int percent, String apps) {
    return '$percent% времени за последние 7 дней приходится на приложения без категории, в основном $apps. Правило категории поможет рассортировать их.';
  }

  @override
  String get crHintAction => 'Добавить правило';

  @override
  String get crHintDismiss => 'Закрыть';

  @override
  String get wtSectionTitle => 'Заголовки окон';

  @override
  String get wtToggleTitle => 'Записывать заголовки окон';

  @override
  String get wtToggleDescription =>
      'Запоминает, в каких окнах вы проводите время (например, заголовок документа или страницы), опрашивая примерно раз в минуту. Заголовки остаются на этом устройстве, подчиняются фильтрам конфиденциальности, и сохраняются только 15 самых долгих на приложение в день. По умолчанию выключено.';

  @override
  String get wtClearTitle => 'Удалить сохраненные заголовки';

  @override
  String get wtClearDescription =>
      'Удаляет все записанные заголовки окон. Общие итоги использования не изменятся.';

  @override
  String get wtClearAction => 'Удалить заголовки';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Заголовки удалены из $count записей',
      few: 'Заголовки удалены из $count записей',
      one: 'Заголовки удалены из 1 записи',
      zero: 'Сохраненные заголовки не найдены',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => 'Топ окон (за последние 7 дней)';

  @override
  String get wtOther => 'Другие окна';

  @override
  String get insTitle => 'Инсайты';

  @override
  String get insTrendsTitle => 'Эта неделя vs прошлая неделя';

  @override
  String get insThisWeek => 'Эта неделя';

  @override
  String get insLastWeek => 'Прошлая неделя';

  @override
  String get insByCategory => 'По категориям';

  @override
  String get insBiggestChanges => 'Наибольшие изменения';

  @override
  String get insNoData => 'Пока недостаточно данных.';

  @override
  String get insHeatmapTitle => 'Дневная активность, последние 26 недель';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date: $time';
  }

  @override
  String get insLess => 'Меньше';

  @override
  String get insMore => 'Больше';

  @override
  String insLastWeekValue(String time) {
    return 'Прошлая: $time';
  }

  @override
  String get insConsistency => 'Регулярность';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дн.',
      one: '1 день',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return 'В ср. $time / активный день';
  }

  @override
  String get insSelectedDay => 'Выбранный день';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прил.',
      one: '1 приложение',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'Бездействие';

  @override
  String get insLive => 'В РЕАЛЬНОМ ВРЕМЕНИ';

  @override
  String insTodayValue(String time) {
    return 'Сегодня: $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days активных дн.',
      one: '1 активный день',
    );
    return '$_temp0 · $time';
  }

  @override
  String insSelectedSummary(String date, String time) {
    return '$date · $time';
  }

  @override
  String insMatchingWindows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подходящих окон',
      one: '1 подходящее окно',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return 'Показаны первые $shown из $total';
  }

  @override
  String get insHighlightsTitle => 'Главное';

  @override
  String insHlWeekUp(int pct) {
    return 'Экранное время выросло на $pct% по сравнению с прошлой неделей';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'Экранное время снизилось на $pct% по сравнению с прошлой неделей';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$app повлияло на большую часть изменений ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дн. подряд в пределах дневного лимита',
      one: '1 день подряд в пределах дневного лимита',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дн. подряд с активностью',
      one: '1 день подряд с активностью',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return 'Наибольшая активность около $hour';
  }

  @override
  String insHlWeekday(String weekday) {
    return '$weekday — самый загруженный день';
  }

  @override
  String insHlFocus(int pct) {
    return '$pct% времени на этой неделе проведено в продуктивных приложениях';
  }

  @override
  String insHlLate(String time) {
    return 'На этой неделе вы провели $time поздно ночью';
  }

  @override
  String get insPatternTitle => 'Периоды активности';

  @override
  String get insPeakHour => 'Час пик';

  @override
  String get insBusiestWeekday => 'Самый активный день недели';

  @override
  String insAvgPerDay(String time) {
    return 'В среднем $time в день';
  }

  @override
  String get insRecordsTitle => 'Серии и рекорды';

  @override
  String get insCurrentStreak => 'Текущая серия';

  @override
  String get insLongestStreak => 'Лучшая серия';

  @override
  String get insBusiestDay => 'Самый загруженный день';

  @override
  String get insLightestDay => 'Самый свободный день';

  @override
  String get insBusiestWeek => 'Самая загруженная неделя';

  @override
  String insStreakGoalNote(String time) {
    return 'Учитываются дни в пределах лимита $time в день.';
  }

  @override
  String get insStreakActiveNote =>
      'Учитываются дни с любой активностью. Включите общий лимит в «Оповещения и лимиты», чтобы считать дни по цели.';

  @override
  String insGoalProgress(int hit, int total) {
    return 'В пределах лимита $hit из $total дн. за последнюю неделю';
  }

  @override
  String get insFocusTitle => 'Фокус и остальное';

  @override
  String get insProductive => 'Продуктивное';

  @override
  String get insOtherApps => 'Всё остальное';

  @override
  String insFocusShare(int pct) {
    return '$pct% продуктивности';
  }

  @override
  String get insHabitsTitle => 'Привычки использования';

  @override
  String get insAvgSession => 'Среднее время за запуск';

  @override
  String get insOpensPerHour => 'Запусков за активный час';

  @override
  String get insLongestBlock => 'Самая долгая непрерывная работа';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$time в $app';
  }

  @override
  String get insLateNight => 'Поздняя ночь (с 23:00 до 5:00)';

  @override
  String get insVsLastWeek => 'по сравн. с прошлой неделей';

  @override
  String get insAppTrendsTitle => 'Топ приложений за 4 недели';

  @override
  String insWeeksAgo(int count) {
    return '$count нед. назад';
  }

  @override
  String get insTrackedVsLoggedTitle => 'Отслежено и записано';

  @override
  String get insTracked => 'Время приложений';

  @override
  String get insLogged => 'Вручную';

  @override
  String get insNothingLogged => 'За последние 7 дней записей нет.';

  @override
  String get insDevicesTitle => 'По устройствам';

  @override
  String get insTopWindowsTitle => 'Самые используемые окна на этой неделе';

  @override
  String get insFirstApp => 'Первое приложение дня';

  @override
  String get insLastApp => 'Последнее приложение дня';

  @override
  String get insNow => 'Сейчас';

  @override
  String get insStreakAtRecord => 'Вы достигли своей рекордной серии';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count дн. до нового рекорда',
      one: 'Ещё 1 день до нового рекорда',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => 'Временная шкала дня';

  @override
  String get insTimelineOther => 'Другие приложения';

  @override
  String get insTimelineEmpty => 'Нет активности за этот день.';

  @override
  String get insPrevDay => 'Предыдущий день';

  @override
  String get insNextDay => 'Следующий день';

  @override
  String get insSearchTitle => 'Поиск заголовков окон';

  @override
  String get insSearchHint =>
      'Поиск по названию документа, страницы или проекта';

  @override
  String get insSearchDisabled =>
      'Заголовки окон пока не записаны. Включить запись можно в Настройки > Заголовки окон.';

  @override
  String get insSearchNoResults => 'Нет подходящих окон за последние 30 дней.';

  @override
  String get tlTitle => 'Журнал времени';

  @override
  String get tlHint => 'Над чем вы работаете?';

  @override
  String get tlStart => 'Начать';

  @override
  String get tlStop => 'Остановить';

  @override
  String get tlDiscard => 'Сбросить';

  @override
  String get tlAddEntry => 'Добавить запись';

  @override
  String get tlToday => 'Сегодня';

  @override
  String get tlThisWeek => 'Эта неделя';

  @override
  String get tlNothingToday => 'Сегодня ничего не записано.';

  @override
  String get tlDescription =>
      'Записывайте время, которое не отслеживается автоматически, например встречи или чтение. Оно учитывается отдельно от времени приложений, исключая повторный подсчет.';

  @override
  String get tlDurationLabel => 'Продолжительность';

  @override
  String get tlHours => 'часы';

  @override
  String get tlMinutes => 'минуты';

  @override
  String get tlDateLabel => 'Дата';

  @override
  String get tlErrorLabel => 'Укажите, над чем вы работали.';

  @override
  String get tlErrorDuration => 'Введите продолжительность больше нуля.';

  @override
  String get clTitle => 'Лимиты категорий';

  @override
  String get clDescription =>
      'Получайте оповещение, когда суммарное время в категории превышает дневной лимит. Это только оповещения; приложения не блокируются.';

  @override
  String get clAdd => 'Добавить лимит';

  @override
  String get clEdit => 'Изменить лимит';

  @override
  String get clLimitLabel => 'Дневной лимит';

  @override
  String get clErrorLimit => 'Введите лимит больше нуля.';

  @override
  String get clErrorCategory => 'Выберите категорию.';

  @override
  String get clActionLabel => 'Когда лимит достигнут';

  @override
  String get clActionAlert => 'Только уведомить';

  @override
  String get clActionSoft => 'Мягкая блокировка (можно закрыть)';

  @override
  String get clActionHard => 'Жёсткая блокировка';

  @override
  String get clExcludedLabel => 'Исключённые приложения';

  @override
  String get clExcludedAdd => 'Исключить приложение из этого лимита';

  @override
  String get clExcludedHint =>
      'Эти приложения не учитываются в лимите и никогда не блокируются им.';

  @override
  String get cvTitle => 'Видимость категорий';

  @override
  String get cvDescription =>
      'Сделайте все приложения и сайты категории приватными или скрытыми. Приватные элементы видны только при разблокированном приватном режиме. Скрытые не показываются и не отслеживаются. Настройки отдельных элементов сохраняются, поэтому возврат к «Обычной» всё восстанавливает.';

  @override
  String get cvNormal => 'Обычная';

  @override
  String get cvPrivate => 'Приватная';

  @override
  String get cvHidden => 'Скрытая';

  @override
  String get cvAdd => 'Добавить категорию';

  @override
  String get ddTitle => 'Дневной дайджест';

  @override
  String get ddToggleTitle => 'Дневной дайджест';

  @override
  String get ddToggleDescription =>
      'Уведомление с итогами дня после наступления выбранного часа. Приватные приложения исключаются.';

  @override
  String get ddHourLabel => 'Отправлять после';

  @override
  String get dsTitle => 'Синхронизация устройств';

  @override
  String get dsDescription =>
      'Делитесь данными об использовании с другими компьютерами через папку, которую Dropbox, iCloud Drive или Syncthing уже синхронизируют. Каждое устройство записывает только свой файл, а данные других устройств отображаются в Инсайтах, не смешиваясь с вашими. Приватные приложения, сайты и заголовки окон никогда не передаются. Отключение синхронизации удаляет файл этого устройства из папки.';

  @override
  String get dsToggle => 'Синхронизировать через папку';

  @override
  String get dsFolder => 'Папка синхронизации';

  @override
  String get dsNoFolder => 'Папка не выбрана';

  @override
  String get dsChooseFolder => 'Выбрать папку';

  @override
  String get dsDeviceName => 'Имя этого устройства';

  @override
  String get dsSyncNow => 'Синхронизировать сейчас';

  @override
  String get dsNeverSynced => 'Еще не синхронизировано';

  @override
  String dsLastSynced(String time) {
    return 'Последняя синхронизация: $time';
  }

  @override
  String get dsOtherDevices => 'Другие устройства';

  @override
  String get dsNoOthers =>
      'Другие устройства пока не найдены. Включите синхронизацию на другом компьютере и выберите ту же папку.';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · обновлено $time';
  }

  @override
  String dsError(String error) {
    return 'Ошибка синхронизации: $error';
  }

  @override
  String get insThisDevice => 'Это устройство';

  @override
  String get insAllDevices => 'Все устройства';

  @override
  String insTimelineUnplaced(String time) {
    return '$time этого дня не показано выше, так как точное время суток не было записано.';
  }

  @override
  String get mcpEnableTitle => 'Разрешить подключение ИИ-ассистентов';

  @override
  String mcpStatusError(String error) {
    return 'Не удалось запустить: $error';
  }

  @override
  String get mcpPortTitle => 'Порт';

  @override
  String get mcpPortDescription =>
      'Ассистенты подключаются к этому порту. Измените его, если он занят другой программой.';

  @override
  String get mcpPickFreePort => 'Выбрать свободный порт';

  @override
  String get mcpAutoOffTitle => 'Выключать автоматически';

  @override
  String get mcpAutoOffDescription =>
      'Выключает сервер через некоторое время, чтобы он не остался включённым случайно.';

  @override
  String get mcpAutoOffNever => 'Никогда';

  @override
  String get mcpAutoOff30m => 'Через 30 минут';

  @override
  String get mcpAutoOff1h => 'Через 1 час';

  @override
  String get mcpAutoOff8h => 'Через 8 часов';

  @override
  String get mcpClientsTitle => 'Ассистенты';

  @override
  String get mcpClientsEmpty =>
      'Ассистентов пока нет. Добавьте одного, чтобы получить токен подключения.';

  @override
  String get mcpAddClient => 'Добавить ассистента';

  @override
  String mcpClientLastUsed(String when) {
    return 'Последнее использование: $when';
  }

  @override
  String get mcpClientNeverUsed => 'Не использовался';

  @override
  String get mcpClientLimitReached => 'Можно добавить до 10 ассистентов.';

  @override
  String get mcpRevoke => 'Отозвать';

  @override
  String get mcpNewToken => 'Новый токен';

  @override
  String get mcpCreate => 'Создать';

  @override
  String get mcpCancel => 'Отмена';

  @override
  String get mcpDone => 'Готово';

  @override
  String get mcpCopy => 'Копировать';

  @override
  String get mcpCopied => 'Скопировано';

  @override
  String get mcpScopeRangeTitle => 'История';

  @override
  String get mcpScopeRangeDescription =>
      'Насколько далеко назад могут смотреть ассистенты.';

  @override
  String get mcpRange7 => 'Последние 7 дней';

  @override
  String get mcpRange30 => 'Последние 30 дней';

  @override
  String get mcpRange90 => 'Последние 90 дней';

  @override
  String get mcpRange365 => 'Последний год';

  @override
  String get mcpRangeAll => 'Вся история';

  @override
  String get mcpScopeApps => 'Использование приложений';

  @override
  String get mcpScopeWebsites => 'Использование сайтов';

  @override
  String get mcpScopeFocus => 'Сессии фокусировки';

  @override
  String get mcpScopeLimits => 'Лимиты';

  @override
  String get mcpScopeTitles => 'Заголовки окон';

  @override
  String get mcpScopeTitlesDescription =>
      'Заголовки могут содержать личный текст. Требуется включённое отслеживание заголовков окон.';

  @override
  String get mcpScopeHidden => 'Скрытые элементы';

  @override
  String get mcpScopeHiddenDescription =>
      'Включать приложения и сайты, скрытые из ваших списков.';

  @override
  String get mcpPrivateNote =>
      'Элементы, отмеченные как личные, никогда не передаются ассистентам.';

  @override
  String get mcpToolsTitle => 'Инструменты';

  @override
  String get mcpToolsDescription =>
      'Отключите инструменты, которые ассистентам не нужны. Отключённые для них скрыты.';

  @override
  String get mcpActivityTitle => 'Недавняя активность';

  @override
  String get mcpActivityEmpty => 'Запросов пока нет.';

  @override
  String get mcpActivityClear => 'Очистить';

  @override
  String get mcpActivityKeep => 'Вести журнал активности';

  @override
  String get mcpConnectDescription =>
      'Выберите ассистента и скопируйте настройки для вашего инструмента.';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code (терминал)';

  @override
  String get mcpConnectGeneric => 'Другие клиенты (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'Claude Desktop не может подключиться к локальным серверам по URL, поэтому использует небольшое расширение. Сохраните его, откройте файл для установки и вставьте токен, когда попросят.';

  @override
  String get mcpToolStateOff => 'Выкл.';

  @override
  String get mcpToolStateAsk => 'Спрашивать';

  @override
  String get mcpToolStateOn => 'Разрешить';

  @override
  String get mcpToolsWriteTitle => 'Инструменты, вносящие изменения';

  @override
  String get mcpChangesTitle => 'Изменения, сделанные ассистентами';

  @override
  String get mcpChangesEmpty => 'Изменений пока нет.';

  @override
  String get mcpUndo => 'Отменить';

  @override
  String get mcpUndone => 'Отменено';

  @override
  String get mcpApprovalTitle => 'Ассистент хочет внести изменение';

  @override
  String mcpApprovalFrom(String client) {
    return 'От: $client';
  }

  @override
  String get mcpApprovalAllowOnce => 'Разрешить один раз';

  @override
  String get mcpApprovalAllowSession => 'Разрешить на 30 минут';

  @override
  String get mcpApprovalDeny => 'Запретить';

  @override
  String get mcpOriginsTitle => 'Разрешённые веб-источники';

  @override
  String get mcpOriginsDescription =>
      'Для опытных. Веб-страницы по умолчанию заблокированы. Добавляйте источник вроде https://example.com, только если должен подключаться инструмент в браузере.';

  @override
  String get mcpOriginsInvalid =>
      'Используйте источники вида https://example.com через запятую.';

  @override
  String get mcpBundleSave => 'Сохранить расширение для Claude Desktop';

  @override
  String mcpBundleSaved(String path) {
    return 'Сохранено в $path';
  }

  @override
  String mcpBundleFailed(String error) {
    return 'Не удалось сохранить расширение: $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return 'Установить дневной лимит для «$name»: $limit (сейчас: $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return 'Установить общий дневной лимит: $limit (сейчас: $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return 'Переместить «$name» из «$from» в «$to»';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'Добавить правило: приложения, содержащие «$text», попадают в «$category»';
  }

  @override
  String get mcpChangeFocusStart => 'Начать сессию фокусировки';

  @override
  String get mcpChangeFocusPause => 'Приостановить таймер фокусировки';

  @override
  String get mcpChangeFocusResume => 'Возобновить таймер фокусировки';

  @override
  String get mcpChangeFocusStop =>
      'Остановить сессию фокусировки (прогресс будет сброшен)';

  @override
  String get mcpUndoStaleLimit =>
      'С тех пор лимит снова изменили, поэтому он оставлен как есть.';

  @override
  String get mcpUndoStaleCategory =>
      'С тех пор категорию снова изменили, поэтому она оставлена как есть.';

  @override
  String get mcpUndoRuleGone => 'Правило уже удалено.';

  @override
  String get mcpUndoFailed => 'Не удалось отменить это изменение.';

  @override
  String get mcpToolGetServerInfo => 'Сведения о доступе';

  @override
  String get mcpToolGetScreenTimeSummary => 'Сводка по времени экрана';

  @override
  String get mcpToolGetDailyTotals => 'Итоги по дням';

  @override
  String get mcpToolGetTopApps => 'Самые используемые приложения';

  @override
  String get mcpToolGetAppDetails => 'Сведения о приложении';

  @override
  String get mcpToolGetTopWebsites => 'Самые посещаемые сайты';

  @override
  String get mcpToolGetWebsiteDetails => 'Сведения о сайте';

  @override
  String get mcpToolGetCategoryBreakdown => 'Разбивка по категориям';

  @override
  String get mcpToolComparePeriods => 'Сравнение с предыдущим периодом';

  @override
  String get mcpToolGetLimitsStatus => 'Состояние лимитов';

  @override
  String get mcpToolGetFocusStats => 'Статистика фокусировки';

  @override
  String get mcpToolListCategories => 'Категории';

  @override
  String get mcpToolGetWindowTitles => 'Заголовки окон';

  @override
  String get mcpToolSetAppLimit => 'Установить лимит приложения';

  @override
  String get mcpToolSetSiteLimit => 'Установить лимит сайта';

  @override
  String get mcpToolSetOverallLimit => 'Установить общий дневной лимит';

  @override
  String get mcpToolSetCategory => 'Изменить категорию';

  @override
  String get mcpToolAddCategoryRule => 'Добавить правило категории';

  @override
  String get mcpToolControlFocus => 'Управление таймером фокусировки';

  @override
  String get mcpToolListBrowsers => 'Браузеры';

  @override
  String get mcpToolGetUsagePatterns => 'Шаблоны использования';

  @override
  String get mcpToolGetFocusStatus => 'Состояние таймера фокусировки';

  @override
  String get mcpToolListCategoryRules => 'Правила категорий';

  @override
  String mcpChangeHide(String name) {
    return 'Скрыть «$name» из ваших списков';
  }

  @override
  String get mcpUndoStaleVisibility =>
      'Элемент больше не скрыт, поэтому ничего не изменено.';

  @override
  String get mcpToolGetStreaks => 'Серии дней';

  @override
  String get mcpToolHideItem => 'Скрыть приложение или сайт';

  @override
  String get mcpToolSearchItems => 'Поиск приложений и сайтов';

  @override
  String get mcpToolGetAlertSettings => 'Настройки оповещений';

  @override
  String get mcpToolExportUsageCsv => 'Экспорт использования в CSV';

  @override
  String get mcpToolListCategoryLimits => 'Лимиты по категориям';

  @override
  String get mcpToolGetCategoryVisibility => 'Видимость категорий';

  @override
  String get mcpToolListPrivacyFilters => 'Фильтры приватности';

  @override
  String get mcpToolGetTrackingSettings => 'Настройки отслеживания';

  @override
  String get mcpToolGetFocusSettings => 'Настройки фокуса';

  @override
  String get mcpToolGetDailyDigest => 'Ежедневная сводка';

  @override
  String get mcpToolGetInsights => 'Инсайты';

  @override
  String get mcpToolGetHabitProfile => 'Профиль привычек';

  @override
  String get mcpToolGetWeeklyStory => 'История недели';

  @override
  String get mcpToolGetManualLog => 'Журнал времени вручную';

  @override
  String get mcpToolListDevices => 'Другие устройства';

  @override
  String get mcpToolGetDeviceUsage => 'Использование на других устройствах';

  @override
  String get mcpToolGetExtensionStatus => 'Состояние расширения браузера';

  @override
  String get mcpToolListBlockedSites => 'Заблокированные сайты';

  @override
  String get mcpToolSetCategoryLimit => 'Задать лимит категории';

  @override
  String get mcpToolDeleteCategoryLimit => 'Удалить лимит категории';

  @override
  String get mcpToolExcludeFromCategoryLimit =>
      'Исключить приложение из лимита категории';

  @override
  String get mcpToolAddManualEntry => 'Записать время вручную';

  @override
  String get mcpToolDeleteManualEntry => 'Удалить запись времени';

  @override
  String get mcpToolStartStopwatch => 'Запустить секундомер';

  @override
  String get mcpToolStopStopwatch => 'Остановить секундомер';

  @override
  String get mcpToolSetFocusSettings => 'Изменить настройки фокуса';

  @override
  String get mcpToolSetAlertSettings => 'Изменить настройки оповещений';

  @override
  String get mcpToolSetNotificationTypes => 'Изменить типы уведомлений';

  @override
  String get mcpToolSetDailyDigest => 'Изменить ежедневную сводку';

  @override
  String get mcpToolUpdateCategoryRule => 'Изменить правило категории';

  @override
  String get mcpToolDeleteCategoryRule => 'Удалить правило категории';

  @override
  String get mcpToolMoveCategoryRule => 'Изменить порядок правила категории';

  @override
  String get mcpToolCreateCategory => 'Создать категорию';

  @override
  String get mcpToolRenameItem => 'Переименовать приложение или сайт';

  @override
  String get mcpToolSetCategoryVisibility =>
      'Сделать категорию приватной или скрытой';

  @override
  String get mcpToolMarkPrivate => 'Пометить приложение или сайт как приватные';

  @override
  String get mcpToolRenameBrowser => 'Переименовать браузер';

  @override
  String get mcpToolDismissInsight => 'Скрыть инсайт';

  @override
  String get mcpToolSetBlockingBehavior =>
      'Выбрать действие при достижении лимита';

  @override
  String get mcpToolSetIdleTimeout => 'Задать время простоя';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return 'Установить лимит $limit в день для категории «$category» (сейчас: $previous)';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return 'Установить мягкий лимит $limit в день для категории «$category» (окно, которое можно закрыть; сейчас: $previous)';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return 'Удалить дневной лимит категории «$category»';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return 'Исключить «$name» из лимита категории «$category»';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return 'Снова учитывать «$name» в лимите категории «$category»';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return 'Записать $minutes как «$label» в журнал времени';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return 'Удалить запись времени «$label»';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return 'Запустить секундомер для «$label»';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'Остановить секундомер «$label» и записать время';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return 'Изменить настройки фокуса: $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'Изменить настройки оповещений: $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return 'Изменить уведомления: $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return 'Включить ежедневную сводку в $hour';
  }

  @override
  String get mcpChangeDigestOff => 'Выключить ежедневную сводку';

  @override
  String mcpChangeIdle(String seconds) {
    return 'Считать меня неактивным после $seconds без ввода';
  }

  @override
  String get mcpChangeBlockingSoft =>
      'При достижении лимита показывать окно, которое можно закрыть';

  @override
  String get mcpChangeBlockingNone => 'При достижении лимита только напоминать';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return 'Изменить правило категории для «$text»: теперь в «$category»';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return 'Включить правило категории для «$text»';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return 'Выключить правило категории для «$text»';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return 'Удалить правило категории для «$text»';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return 'Переместить правило категории для «$text» на позицию $position';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return 'Создать категорию «$name»';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return 'Переименовать «$name» в «$newName»';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return 'Сделать категорию «$category» приватной';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return 'Скрыть категорию «$category»';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return 'Пометить «$name» как приватное';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'Переименовать браузер «$oldName» в «$newName»';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return 'Скрыть инсайт «$title»';
  }

  @override
  String get mcpChangeFocusShortBreak => 'Начать короткий перерыв';

  @override
  String get mcpChangeFocusLongBreak => 'Начать длинный перерыв';

  @override
  String get mcpUndoStaleValue =>
      'С тех пор это изменили, поэтому ничего не отменено.';

  @override
  String get mcpScopeManual => 'Журнал времени вручную';

  @override
  String get mcpScopeManualDescription =>
      'Подписи, которые вы ввели для времени, записанного вручную. По умолчанию выключено.';

  @override
  String get mcpScopeDevices => 'Другие устройства';

  @override
  String get mcpScopeDevicesDescription =>
      'Использование, которым делятся ваши другие компьютеры через синхронизацию устройств. По умолчанию выключено.';

  @override
  String get mcpCompactToolsTitle => 'Компактный список инструментов';

  @override
  String get mcpCompactToolsDescription =>
      'Показывает ассистентам короткий список групп инструментов вместо всех инструментов, что сильно экономит контекст. Нужные инструменты они находят сами. Отключите, если ассистент не может найти инструменты.';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return 'Удалить $client?';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client сразу теряет доступ, а его токен перестаёт работать.';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return 'Создать новый токен для $client?';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return 'Текущий токен перестанет работать сразу. Новый нужно передать $client.';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return 'Истекает через $seconds с';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'Запрос $current из $total';
  }

  @override
  String get mcpApprovalSessionNote =>
      '«Разрешить на 30 минут» действует только для этого типа изменений от этого ассистента.';

  @override
  String get mcpApprovalCareful =>
      'Это меняет работу лимитов, блокировки, отслеживания или приватности. Проверьте внимательно.';

  @override
  String get mcpToolOffByDefault =>
      'По умолчанию выключено, так как меняет работу лимитов, отслеживания или приватности.';

  @override
  String get mcpToolNeedsScope =>
      'Недоступно, пока выключен соответствующий доступ к данным выше.';

  @override
  String get mcpToolsSearch => 'Поиск инструментов';

  @override
  String get mcpToolsNoMatch => 'Ничего не найдено.';

  @override
  String get mcpPortInvalid => 'Введите порт от 1024 до 65535.';

  @override
  String get mcpPortChangeNote =>
      'Смена порта отключает ассистентов. После этого обновите их настройки подключения.';

  @override
  String get mcpShowMore => 'Показать ещё';

  @override
  String get mcpShowFewer => 'Показать меньше';

  @override
  String get mcpChangesDescription =>
      'Изменения можно отменить здесь в течение 7 дней.';

  @override
  String get mcpCatOverview => 'Обзор и отчёты';

  @override
  String get mcpCatApps => 'Приложения';

  @override
  String get mcpCatWebsites => 'Сайты и браузеры';

  @override
  String get mcpCatLimits => 'Лимиты и оповещения';

  @override
  String get mcpCatFocus => 'Таймер фокуса';

  @override
  String get mcpCatOrganize => 'Категории и названия';

  @override
  String get mcpCatPrivacy => 'Приватность';

  @override
  String get mcpCatInsights => 'Аналитика';

  @override
  String get mcpCatTimeLog => 'Ручной учёт времени';

  @override
  String get mcpCatDevices => 'Другие устройства';

  @override
  String get mcpCatTracking => 'Отслеживание';

  @override
  String get mcpConnectTokenHint =>
      'Выберите ассистента, и его токен подставится ниже, готовый к копированию. Ассистентам, созданным до этого обновления, сначала нужен новый токен.';

  @override
  String get mcpShowToken => 'Показать токен';

  @override
  String get mcpConnectChoose => 'Ассистент для подстановки';

  @override
  String get mcpConnectPlaceholder => 'Заполнитель (без токена)';

  @override
  String get aiButtonLabel => 'Ассистент';

  @override
  String get aiButtonTooltip => 'Открыть ИИ-ассистента';

  @override
  String get aiPageTitle => 'Ассистент';

  @override
  String get aiNewChat => 'Новый чат';

  @override
  String get aiHistory => 'Чаты';

  @override
  String get aiSettingsButton => 'Настройки ИИ';

  @override
  String get aiChangeModel => 'Сменить модель';

  @override
  String get aiGreeting => 'Что хотите посмотреть?';

  @override
  String get aiGreetingSub =>
      'Спрашивайте о своём экранном времени. Ассистент читает вашу статистику и только с вашего согласия меняет лимиты и настройки.';

  @override
  String get aiStarterWeekTitle => 'Как прошла моя неделя?';

  @override
  String get aiStarterWeekArea => 'Обзор';

  @override
  String get aiStarterWeekPrompt =>
      'Сделай краткий обзор моего экранного времени за эту неделю: общее время, главные приложения и сайты и сравнение с прошлой неделей.';

  @override
  String get aiStarterDistractTitle => 'Что отвлекает меня больше всего?';

  @override
  String get aiStarterDistractArea => 'Приложения и сайты';

  @override
  String get aiStarterDistractPrompt =>
      'Какие приложения и сайты занимают больше всего времени, не принося пользы? Покажи цифры и отметь закономерности, например время суток.';

  @override
  String get aiStarterLimitsTitle => 'Предложить разумные лимиты';

  @override
  String get aiStarterLimitsArea => 'Лимиты';

  @override
  String get aiStarterLimitsPrompt =>
      'Посмотри на моё недавнее использование и предложи разумные дневные лимиты для приложений и сайтов, где я трачу больше всего времени. Объясни каждый и спроси меня, прежде чем что-либо устанавливать.';

  @override
  String get aiStarterFocusTitle => 'Спланировать время для концентрации';

  @override
  String get aiStarterFocusArea => 'Фокус';

  @override
  String get aiStarterFocusPrompt =>
      'Исходя из того, когда я обычно наиболее активен и что меня отвлекает, предложи расписание фокуса на завтра.';

  @override
  String get aiComposerHint => 'Спросите о своём экранном времени…';

  @override
  String get aiSend => 'Отправить';

  @override
  String get aiStop => 'Остановить';

  @override
  String aiPrivacyRemote(String provider) {
    return 'Ответы приходят от $provider. Данные об экранном времени, которые читает ассистент, отправляются туда.';
  }

  @override
  String get aiPrivacyLocal =>
      'Работает на этом компьютере. Ничего не отправляется в интернет.';

  @override
  String get aiSetupTitle => 'Подключите модель';

  @override
  String get aiSetupBody =>
      'Добавьте свой API-ключ или используйте модель, работающую на этом компьютере. Пока вы этого не сделаете, ничего никуда не отправляется.';

  @override
  String get aiSetupAdd => 'Добавить провайдера';

  @override
  String get aiSetupLocal => 'Использовать локальную модель';

  @override
  String get aiSetupLocalMissing =>
      'Локальный сервер моделей на localhost:11434 не найден. Запустите Ollama или добавьте провайдера вручную.';

  @override
  String aiSetupLocalFound(int count) {
    return 'Найден Ollama, моделей: $count.';
  }

  @override
  String get aiNoModelTitle => 'Выберите модель';

  @override
  String get aiNoModelBody =>
      'У этого провайдера пока не выбрана модель. Откройте настройки ИИ и загрузите или добавьте модель.';

  @override
  String aiConsentTitle(String provider) {
    return 'Отправлять ваши данные в $provider?';
  }

  @override
  String aiConsentBody(String provider) {
    return 'Чтобы ответить, ассистент отправляет прочитанное (например, названия приложений и сайтов и затраченное время) в $provider. Личные и скрытые элементы никогда не включаются. Что он может читать, вы решаете в настройках ИИ.';
  }

  @override
  String get aiConsentAllow => 'Разрешить';

  @override
  String get aiConsentReview => 'Проверить, что он может читать';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шага',
      many: '$count шагов',
      few: '$count шага',
      one: '$count шаг',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => 'Отклонено';

  @override
  String get aiStepFailed => 'Ошибка';

  @override
  String aiStepRunning(String tool) {
    return 'Выполняется $tool…';
  }

  @override
  String get aiThinking => 'Думаю…';

  @override
  String get aiCopy => 'Копировать';

  @override
  String get aiCopied => 'Скопировано';

  @override
  String get aiRegenerate => 'Повторить';

  @override
  String get aiEditMessage => 'Изменить';

  @override
  String get aiEditSend => 'Отправить снова';

  @override
  String get aiCancel => 'Отмена';

  @override
  String get aiCutOff => 'Этот ответ был прерван.';

  @override
  String get aiStoppedNote => 'Остановлено.';

  @override
  String get aiChangesNotUndone =>
      'Изменения, которые ассистент уже сделал, не отменяются. Их можно отменить в настройках ИИ.';

  @override
  String get aiRetry => 'Повторить';

  @override
  String aiRetrying(int seconds) {
    return 'Повтор через $seconds с…';
  }

  @override
  String get aiToolsUnsupported =>
      'Эта модель не умеет пользоваться инструментами: она может общаться, но не читает ваши данные. Для этого выберите другую модель.';

  @override
  String get aiErrAuth => 'Ключ отклонён. Проверьте API-ключ в настройках ИИ.';

  @override
  String get aiErrRate =>
      'Слишком много запросов или закончились средства. Попробуйте позже.';

  @override
  String get aiErrNotFound =>
      'Адрес или модель не найдены. Проверьте их в настройках ИИ.';

  @override
  String get aiErrContext =>
      'Этот разговор слишком длинный для модели. Начните новый чат.';

  @override
  String aiErrBad(String detail) {
    return 'Провайдер отклонил запрос: $detail';
  }

  @override
  String get aiErrServer =>
      'У провайдера возникла проблема. Попробуйте ещё раз чуть позже.';

  @override
  String get aiErrNetwork =>
      'Не удалось связаться с провайдером. Проверьте подключение и адрес.';

  @override
  String get aiErrMalformed =>
      'Провайдер прислал ответ, который не удалось прочитать.';

  @override
  String get aiErrFiltered => 'Модель отказалась отвечать.';

  @override
  String get aiApprovalTitle => 'Ассистент хочет внести изменение';

  @override
  String get aiHistoryEmpty => 'Сохранённых чатов пока нет.';

  @override
  String get aiHistoryOff =>
      'Чаты не сохраняются. Это можно включить в настройках ИИ.';

  @override
  String get aiHistorySearch => 'Поиск по чатам';

  @override
  String get aiHistoryRename => 'Переименовать';

  @override
  String get aiHistoryDelete => 'Удалить';

  @override
  String get aiDeleteChatTitle => 'Удалить этот чат?';

  @override
  String get aiDeleteChatBody =>
      'Он будет удалён с этого устройства без возможности восстановления.';

  @override
  String get aiUntitledChat => 'Новый чат';

  @override
  String get aiSettingsTitle => 'Настройки ИИ';

  @override
  String get aiSettingsBack => 'Назад к чату';

  @override
  String get aiTabProviders => 'Провайдеры';

  @override
  String get aiTabAssistant => 'Ассистент';

  @override
  String get aiTabAccess => 'Доступ к данным';

  @override
  String get aiTabTools => 'Инструменты';

  @override
  String get aiTabMcp => 'Сервер MCP';

  @override
  String get aiProvidersIntro =>
      'Используйте свой аккаунт у любого провайдера. Ключи хранятся на этом устройстве.';

  @override
  String get aiProvidersEmpty => 'Провайдеров пока нет.';

  @override
  String get aiAddProvider => 'Добавить провайдера';

  @override
  String get aiEditProvider => 'Изменить';

  @override
  String get aiProviderPreset => 'Провайдер';

  @override
  String get aiProviderName => 'Название';

  @override
  String get aiProviderType => 'Тип API';

  @override
  String get aiTypeOpenai => 'Совместимый с OpenAI';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'Адрес';

  @override
  String get aiProviderUrlInvalid =>
      'Введите полный адрес, например https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return 'Запросы отправляются на: $url';
  }

  @override
  String get aiProviderPlainHttp =>
      'Этот адрес не зашифрован. Используйте его только для программы на этом компьютере или в доверенной сети.';

  @override
  String get aiProviderKey => 'API-ключ';

  @override
  String get aiProviderKeySaved =>
      'Ключ сохранён. Введите новый, чтобы заменить его.';

  @override
  String get aiProviderKeyNone => 'Этому провайдеру ключ не нужен.';

  @override
  String get aiProviderGetKey => 'Получить ключ';

  @override
  String get aiProviderKeyChangedNote =>
      'При смене адреса сохранённый ключ удаляется, чтобы он никогда не отправлялся на другой хост.';

  @override
  String get aiProviderKeyFailed =>
      'Этот компьютер не смог безопасно сохранить ключ, поэтому ничего не сохранено.';

  @override
  String get aiProviderTest => 'Проверить подключение';

  @override
  String get aiProviderTestOk => 'Подключено.';

  @override
  String get aiProviderFetchModels => 'Загрузить модели';

  @override
  String aiProviderFetched(int count) {
    return 'Найдено моделей: $count.';
  }

  @override
  String get aiProviderModels => 'Модели в чате';

  @override
  String get aiProviderModelsHint =>
      'Отметьте модели, которые хотите выбирать в чате.';

  @override
  String get aiProviderNoModelList =>
      'Этот сервис не вернул список моделей. Добавьте модель по названию ниже.';

  @override
  String get aiProviderAddModel => 'Добавить модель по названию';

  @override
  String get aiProviderAddModelHint => 'Название модели';

  @override
  String get aiProviderDefault => 'По умолчанию';

  @override
  String get aiProviderLocalBadge => 'На этом компьютере';

  @override
  String get aiProviderSave => 'Сохранить';

  @override
  String get aiProviderRemove => 'Удалить провайдера';

  @override
  String aiProviderRemoveConfirm(String name) {
    return 'Удалить $name? Сохранённый ключ будет удалён.';
  }

  @override
  String get aiProviderNameRequired => 'Укажите название провайдера.';

  @override
  String get aiAllowWritesTitle => 'Разрешить изменения';

  @override
  String get aiAllowWritesDesc =>
      'Позволяет ассистенту менять лимиты и настройки. Каждое изменение по-прежнему требует вашего подтверждения.';

  @override
  String get aiSaveHistoryTitle => 'Сохранять чаты на этом устройстве';

  @override
  String get aiSaveHistoryDesc =>
      'Хранит разговоры, чтобы их можно было открыть снова. Отключите, чтобы ничего не сохранялось.';

  @override
  String get aiMaxStepsTitle => 'Шагов на ответ';

  @override
  String get aiMaxStepsDesc =>
      'Сколько вызовов инструментов ассистент может сделать на один вопрос.';

  @override
  String get aiInstructionsTitle => 'Ваши инструкции';

  @override
  String get aiInstructionsDesc =>
      'Добавляются в каждый чат, например как вы хотите, чтобы писались ответы.';

  @override
  String get aiInstructionsHint =>
      'Например: отвечай коротко и указывай минуты, а не секунды.';

  @override
  String get aiCompactTitle => 'Компактный список инструментов';

  @override
  String get aiCompactDesc =>
      'Отправляет короткий список инструментов, остальные ассистент ищет сам. Расходует намного меньше токенов.';

  @override
  String get aiClearChats => 'Удалить все чаты';

  @override
  String get aiClearChatsConfirm =>
      'Удалить все сохранённые чаты? Это нельзя отменить.';

  @override
  String get aiClearChatsDone => 'Все чаты удалены.';

  @override
  String get aiAccessIntro =>
      'Что ассистент может читать. Это не зависит от того, что могут читать другие приложения через сервер MCP.';

  @override
  String get aiConsentedTitle =>
      'Провайдеры, которым вы разрешили получать данные';

  @override
  String get aiConsentedNone => 'Пока нет.';

  @override
  String get aiConsentRevoke => 'Спрашивать снова';

  @override
  String get aiToolsIntro =>
      'Отключайте отдельные инструменты или требуйте подтверждения для изменений. Осторожные инструменты по умолчанию выключены.';

  @override
  String get aiToolsNone => 'Здесь нет доступных инструментов.';

  @override
  String get aiWebReadOnly =>
      'В расширении для браузера ассистент может читать время на сайтах, но ничего не может менять.';

  @override
  String get aiCardTitle => 'ИИ-ассистент';

  @override
  String get aiCardDescription =>
      'Общайтесь с моделью о своём экранном времени со своим API-ключом и разрешайте другим приложениям подключаться через MCP.';

  @override
  String get aiCardOpen => 'Открыть настройки ИИ';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Настроено $count провайдера',
      many: 'Настроено $count провайдеров',
      few: 'Настроено $count провайдера',
      one: 'Настроен $count провайдер',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'Провайдер пока не настроен';

  @override
  String get aiEffortLabel => 'Рассуждение';

  @override
  String get aiEffortAuto => 'Авто';

  @override
  String get aiEffortOff => 'Выкл.';

  @override
  String get aiEffortLow => 'Низкое';

  @override
  String get aiEffortMedium => 'Среднее';

  @override
  String get aiEffortHigh => 'Высокое';

  @override
  String get aiEffortHint =>
      'Насколько долго модель думает перед ответом. Чем выше, тем медленнее и больше токенов. Поддерживается не всеми моделями.';

  @override
  String get aiProfileTitle => 'О вас';

  @override
  String get aiProfileDesc =>
      'Передаётся ассистенту в каждом чате, чтобы он обращался к вам и отвечал так, как вам удобно.';

  @override
  String get aiProfileNameHint => 'Как к вам обращаться?';

  @override
  String get aiProfileAboutHint =>
      'Что ему стоит знать: ваши цели, расписание, что хотите сократить.';

  @override
  String get aiMemoryTitle => 'Память';

  @override
  String get aiMemoryDesc =>
      'Короткие заметки, которые ассистент помнит в каждом чате. Они хранятся на этом устройстве и отправляются вашему провайдеру с каждым сообщением.';

  @override
  String get aiMemoryEnableTitle => 'Использовать память';

  @override
  String get aiMemoryAdd => 'Добавить заметку';

  @override
  String get aiMemoryHint =>
      'Например: учусь с 9 до 12, не предлагай лимиты в это время.';

  @override
  String get aiMemoryEmpty => 'Заметок пока нет.';

  @override
  String get aiMemoryRemove => 'Удалить';

  @override
  String get aiMemoryFull =>
      'Память заполнена. Удалите заметку, чтобы добавить новую.';

  @override
  String get aiAutoCompactTitle => 'Сжимать длинные чаты';

  @override
  String get aiAutoCompactDesc =>
      'Когда чат становится длинным, старые сообщения заменяются кратким резюме, чтобы разговор продолжался. Полный чат остаётся на экране.';

  @override
  String get aiCompacting => 'Подводится итог предыдущей беседы…';

  @override
  String get aiRemember => 'Запомнить это';

  @override
  String get aiRemembered => 'Сохранено в памяти';

  @override
  String get aiConnectLink =>
      'Использовать Claude, ChatGPT или другое приложение';

  @override
  String get aiConnectTitle => 'Используйте своё ИИ-приложение со Scolect';

  @override
  String get aiConnectIntro =>
      'Уже пользуетесь ИИ-приложением вроде Claude, ChatGPT или Cursor? Разрешите ему видеть ваше экранное время и задавайте вопросы там, а не здесь. Это займёт около минуты.';

  @override
  String get aiConnectStep1Title =>
      'Разрешите другие приложения на этом компьютере';

  @override
  String get aiConnectStep1Body =>
      'Это открывает подключение только на этом компьютере, поэтому запрашивать у Scolect статистику смогут лишь настроенные вами приложения. Сам Scolect ничего не отправляет в интернет; подключённое приложение может передать прочитанные данные своему провайдеру ИИ. Это можно отключить в любой момент.';

  @override
  String get aiConnectStep2Title =>
      'Выберите приложение и скопируйте настройку';

  @override
  String get aiConnectStep2Body =>
      'Выберите своё приложение в списке. Scolect покажет, что именно копировать и куда вставить.';

  @override
  String get aiConnectStep3Title => 'Вставьте и перезапустите приложение';

  @override
  String get aiConnectStep3Body =>
      'Затем спросите, например: «Сколько времени я провёл на YouTube на этой неделе?»';

  @override
  String get aiConnectStep4Title => 'Вы всё контролируете';

  @override
  String get aiConnectStep4Body =>
      'Приложения читают только то, что вы разрешили, а Scolect спрашивает вас перед любым изменением.';

  @override
  String get aiConnectOn => 'Другие приложения могут подключаться';

  @override
  String get aiConnectOff => 'Другие приложения не могут подключаться';

  @override
  String get aiConnectOpenSetup => 'Выбрать приложение и скопировать настройку';

  @override
  String get aiConnectClose => 'Закрыть';

  @override
  String get aiSetupConnectChip => 'Подключить модель';

  @override
  String get aiToolHelp => 'Заглянул в справку';

  @override
  String get aiToolRemember => 'Сохранил заметку в памяти';

  @override
  String get aiToolForget => 'Удалил заметку из памяти';

  @override
  String get aiCodeCopy => 'Копировать код';

  @override
  String get aiPrivateChat => 'Приватный чат (не сохраняется)';

  @override
  String get aiPrivateBanner => 'Приватный чат: эта беседа не будет сохранена.';

  @override
  String get aiMoreMenu => 'Ещё';

  @override
  String get aiCopyChat => 'Скопировать чат как Markdown';

  @override
  String get aiChatCopied => 'Чат скопирован';

  @override
  String get aiWhatIsSent => 'Что отправляется';

  @override
  String get aiSentTitle => 'Что получает модель';

  @override
  String get aiSentBody =>
      'С каждым сообщением выбранный вами провайдер получает инструкции ниже, беседу до этого момента и результаты использованных инструментов. Больше ничего не покидает ваш компьютер.';

  @override
  String get aiSentNothing =>
      'Сначала отправьте сообщение, чтобы увидеть, что отправляется.';

  @override
  String aiSentTools(int count) {
    return 'Доступные инструменты ($count)';
  }

  @override
  String get aiSentSystem => 'Инструкции';

  @override
  String aiTokensUsed(String amount) {
    return 'Токенов в этом чате: $amount';
  }

  @override
  String get aiAutoDeleteTitle => 'Удалять старые чаты';

  @override
  String get aiAutoDeleteDesc =>
      'Сохранённые чаты старше этого срока удаляются автоматически. Закреплённые остаются.';

  @override
  String get aiAutoDeleteNever => 'Никогда';

  @override
  String aiAutoDeleteDays(int count) {
    return 'Через $count дн.';
  }

  @override
  String get aiWizardStart => 'Настроить с помощником';

  @override
  String aiWizardStep(int step, int total) {
    return 'Шаг $step из $total';
  }

  @override
  String get aiWizardPickTitle => 'Какую модель использовать?';

  @override
  String get aiWizardPickBody =>
      'Ассистенту нужна модель. Выберите одну; её можно сменить в любой момент.';

  @override
  String get aiWizardLocalName => 'На этом компьютере';

  @override
  String get aiWizardLocalDesc =>
      'Работает на вашем компьютере через Ollama. Приватно, без аккаунта и ключа.';

  @override
  String get aiWizardCloudDesc =>
      'Облако компании. Нужны аккаунт и ключ; использование может быть платным.';

  @override
  String get aiWizardOther => 'Другое…';

  @override
  String aiWizardKeyTitle(String name) {
    return 'Добавьте ключ $name';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'Ключ — это как пароль, который позволяет Scolect общаться с $name от вашего имени. Создайте его на сайте и вставьте сюда.';
  }

  @override
  String aiWizardGetKey(String name) {
    return 'Открыть страницу ключей $name';
  }

  @override
  String get aiWizardKeyHint => 'Вставьте ключ сюда';

  @override
  String get aiWizardKeyStays =>
      'Ключ надёжно хранится на этом компьютере и отправляется только этой компании.';

  @override
  String get aiWizardLocalBody =>
      'Сначала установите и запустите Ollama, затем нажмите «Далее». Scolect найдёт его на этом компьютере.';

  @override
  String get aiWizardNext => 'Далее';

  @override
  String get aiWizardBack => 'Назад';

  @override
  String get aiWizardModelsTitle => 'Выберите модели';

  @override
  String get aiWizardModelsBody =>
      'Отметьте одну или несколько. Переключаться между ними можно в чате.';

  @override
  String aiWizardPrivacy(String name) {
    return 'Когда вы задаёте вопрос, нужные данные (названия приложений, время) отправляются в $name. Что ассистент может читать, можно ограничить в его настройках.';
  }

  @override
  String get aiWizardFinish => 'Начать общение';

  @override
  String get aiWizardNoModels =>
      'Подключено, но список моделей пуст. Закройте окно и добавьте модель вручную в настройках.';

  @override
  String get aiWizardKeyMissing => 'Сначала вставьте ключ.';

  @override
  String get aiHistoryPin => 'Закрепить';

  @override
  String get aiHistoryUnpin => 'Открепить';

  @override
  String get aiDisclaimerTitle => 'Используйте свою модель ИИ';

  @override
  String get aiDisclaimerBody =>
      'Scolect — программа с открытым исходным кодом и не предоставляет модели или инференс ИИ. Чтобы пользоваться ассистентом, подключите своего провайдера и API-ключ. Всё, что вы используете, отправляется выбранному провайдеру: сообщения, профиль, память и результаты инструментов. Мы не собираем ваши данные, они остаются на вашем устройстве, но провайдер получает всё необходимое для ответа.';

  @override
  String get aiDisclaimerDismiss => 'Понятно';

  @override
  String get aiAgentTitle => 'Характер ассистента';

  @override
  String get aiAgentDesc =>
      'Дайте ассистенту имя и выберите, как он говорит и ведёт себя.';

  @override
  String get aiAgentNameHint => 'Как он должен называться?';

  @override
  String get aiPersonaLabel => 'Характер';

  @override
  String get aiPersonaBalanced => 'Сбалансированный';

  @override
  String get aiPersonaFriendly => 'Дружелюбный';

  @override
  String get aiPersonaConcise => 'Краткий';

  @override
  String get aiPersonaCoach => 'Наставник';

  @override
  String get aiPersonaDirect => 'Прямой';

  @override
  String get aiPersonaCustomHint =>
      'Опишите, как он должен говорить и вести себя. Например: терпеливый, использует простые слова, задаёт один вопрос за раз.';

  @override
  String get aiDisplayTitle => 'Отображение чата';

  @override
  String get aiShowToolsTitle => 'Показывать вызовы инструментов';

  @override
  String get aiShowToolsDesc =>
      'Показывать шаги, которые выполнил ассистент, включая использованные инструменты.';

  @override
  String get aiShowThinkingTitle => 'Показывать ход работы';

  @override
  String get aiShowThinkingDesc =>
      'Показывать статус размышлений, повторов и выполнения инструментов, пока ассистент отвечает.';

  @override
  String get aiShowTokensTitle => 'Показывать счётчик токенов';

  @override
  String get aiShowTokensDesc =>
      'Показывать, сколько токенов использовал этот чат.';

  @override
  String get aiShowStartersTitle => 'Показывать подсказки в новом чате';

  @override
  String get aiShowStartersDesc =>
      'Показывать примеры вопросов, когда чат пуст.';

  @override
  String get aiShowFollowUpsTitle => 'Показывать уточняющие вопросы';

  @override
  String get aiShowFollowUpsDesc =>
      'Показывать предложенные следующие вопросы под ответом.';

  @override
  String get aiContextTitle => 'Лимит контекста';

  @override
  String get aiContextDesc =>
      'Сколько переписки модель может удерживать одновременно. «Авто» использует известный лимит модели.';

  @override
  String get aiContextAuto => 'Авто';

  @override
  String get countBackgroundAudioTitle =>
      'Учитывать сайты со звуком в других вкладках';

  @override
  String get countBackgroundAudioDescription =>
      'Также учитывать время сайта, который воспроизводит аудио или видео во вкладке, на которую вы не смотрите, например музыку или видео, которое вы слушаете за работой. По умолчанию выключено.';

  @override
  String get guardianSectionTitle => 'Родительский контроль';

  @override
  String get guardianStatusOff => 'Выключен';

  @override
  String get guardianStatusLocked => 'Включён, заблокирован';

  @override
  String get guardianStatusUnlocked => 'Включён, разблокирован';

  @override
  String get guardianIntro =>
      'Защитите лимиты, блокировку и отслеживание PIN-кодом опекуна. Без PIN-кода никто не сможет увеличить или убрать лимит, скрыть использование, восстановить резервную копию или позволить ассистенту менять настройки.';

  @override
  String get guardianAdminNote =>
      'Это работает только в обычной учётной записи (без прав администратора). Пользователь с правами администратора всё равно может закрыть или удалить Scolect; такие попытки записываются в журнал ниже.';

  @override
  String get guardianEnableTitle => 'Включить родительский контроль';

  @override
  String get guardianEnableDescription =>
      'Задайте PIN-код и храните код восстановления там, где ребёнок его не увидит.';

  @override
  String get guardianEnableAction => 'Настроить';

  @override
  String get guardianDisableTitle => 'Отключить родительский контроль';

  @override
  String get guardianDisableDescription =>
      'Удаляет PIN-код и разблокирует все настройки.';

  @override
  String get guardianDisableAction => 'Отключить';

  @override
  String get guardianUnlockTitle => 'Разблокировать настройки';

  @override
  String get guardianUnlockDescription =>
      'Требуется для изменения лимитов, блокировки, отслеживания и ассистентов.';

  @override
  String get guardianUnlockAction => 'Разблокировать';

  @override
  String get guardianLockNow => 'Заблокировать сейчас';

  @override
  String get guardianLockedTitle => 'Требуется PIN-код опекуна';

  @override
  String get guardianLockedDescription =>
      'Родительский контроль включён. Введите PIN-код опекуна, чтобы продолжить.';

  @override
  String get guardianPinPlaceholder => 'PIN-код опекуна';

  @override
  String get guardianPinWrong => 'Неверный PIN-код.';

  @override
  String guardianPinLockedOut(int minutes) {
    return 'Слишком много попыток. Повторите через $minutes мин.';
  }

  @override
  String get guardianForgotPin => 'Забыли PIN-код?';

  @override
  String get guardianNewPinPlaceholder => 'Новый PIN-код (не менее 4 символов)';

  @override
  String get guardianConfirmPinPlaceholder => 'Повторите PIN-код';

  @override
  String get guardianPinTooShort => 'Используйте не менее 4 символов.';

  @override
  String get guardianPinMismatch => 'PIN-коды не совпадают.';

  @override
  String get guardianChangePinTitle => 'Изменить PIN-код';

  @override
  String get guardianChangePinDescription => 'Нужен текущий PIN-код.';

  @override
  String get guardianCurrentPinPlaceholder => 'Текущий PIN-код';

  @override
  String get guardianRecoveryTitle => 'Сохраните код восстановления';

  @override
  String get guardianRecoveryDescription =>
      'Этот код сбрасывает PIN-код, если вы его забудете. Он показывается только один раз. Если потеряны и PIN-код, и код восстановления, остаётся только сбросить данные Scolect.';

  @override
  String get guardianRecoverySaved => 'Я сохранил код';

  @override
  String get guardianRecoveryEnterCode => 'Код восстановления';

  @override
  String get guardianRecoveryAction => 'Сбросить PIN-код';

  @override
  String get guardianRecoveryWrong => 'Неверный код.';

  @override
  String get guardianDoneAction => 'Готово';

  @override
  String get guardianBlockingNote =>
      'Установлена жёсткая блокировка, чтобы лимиты действительно соблюдались, а не только отображались.';

  @override
  String get guardianDowntimeTitle => 'Время отдыха';

  @override
  String get guardianDowntimeDescription =>
      'Блокирует все приложения, кроме разрешённых, в указанные ниже интервалы, например ночью или во время учёбы.';

  @override
  String get guardianDowntimeAddWindow => 'Добавить интервал';

  @override
  String get guardianDowntimeEditWindow => 'Изменить интервал';

  @override
  String get guardianDowntimeName => 'Название';

  @override
  String get guardianDowntimeDays => 'Дни';

  @override
  String get guardianDowntimeFrom => 'С';

  @override
  String get guardianDowntimeTo => 'До';

  @override
  String get guardianDowntimeNoWindows => 'Интервалов отдыха пока нет.';

  @override
  String get guardianDowntimeNameDefault => 'Время отдыха';

  @override
  String get guardianAllowedAppsTitle => 'Всегда разрешённые приложения';

  @override
  String get guardianAllowedAppsDescription =>
      'Названия или идентификаторы приложений, доступных во время отдыха, через запятую. Finder, Explorer и Scolect разрешены всегда.';

  @override
  String get guardianSave => 'Сохранить';

  @override
  String get guardianDelete => 'Удалить';

  @override
  String get guardianDayMon => 'Пн';

  @override
  String get guardianDayTue => 'Вт';

  @override
  String get guardianDayWed => 'Ср';

  @override
  String get guardianDayThu => 'Чт';

  @override
  String get guardianDayFri => 'Пт';

  @override
  String get guardianDaySat => 'Сб';

  @override
  String get guardianDaySun => 'Вс';

  @override
  String get guardianRequestsTitle => 'Запросы дополнительного времени';

  @override
  String get guardianRequestsEmpty => 'Нет ожидающих запросов.';

  @override
  String guardianRequestWants(String app) {
    return '$app: запрошено дополнительное время.';
  }

  @override
  String get guardianGrant15 => '15 мин';

  @override
  String get guardianGrant60 => '1 час';

  @override
  String get guardianGrantToday => 'До конца дня';

  @override
  String get guardianDeny => 'Отклонить';

  @override
  String get guardianRequestSent =>
      'Запрос на дополнительное время отправлен опекуну.';

  @override
  String get guardianLogTitle => 'Журнал действий';

  @override
  String get guardianLogDescription =>
      'Попытки изменить заблокированные настройки и другие события, сначала новые.';

  @override
  String get guardianLogEmpty => 'Пока пусто.';

  @override
  String get guardianLogClear => 'Очистить журнал';

  @override
  String get guardianLogWrongPin => 'Введён неверный PIN-код';

  @override
  String guardianLogBlocked(String what) {
    return 'Изменение заблокировано: $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return 'Часы переведены назад на $amount';
  }

  @override
  String get guardianLogPolicyEdited =>
      'Заблокированные настройки были изменены вне приложения и восстановлены';

  @override
  String guardianLogGap(String amount) {
    return 'Scolect не работал в течение $amount';
  }

  @override
  String get guardianLogPinChanged => 'PIN-код изменён';

  @override
  String get guardianLogEnabled => 'Родительский контроль включён';

  @override
  String get guardianLogDisabled => 'Родительский контроль отключён';

  @override
  String get guardianLogRecovered =>
      'PIN-код сброшен с помощью кода восстановления';

  @override
  String guardianLogOverride(String what) {
    return 'Выдано дополнительное время: $what';
  }

  @override
  String get guardianClockTitle => 'Коррекция часов';

  @override
  String get guardianClockDescription =>
      'Scolect заметил, что системные часы перевели назад, и продолжает отсчёт с прежнего места. Выполните сброс после исправления действительно неверных часов.';

  @override
  String get guardianClockReset => 'Сбросить';

  @override
  String get guardianSessionTitle => 'Оставлять разблокированным';

  @override
  String get guardianSessionDescription =>
      'Как долго настройки остаются разблокированными после ввода PIN-кода.';

  @override
  String get guardianExitTitle => 'Закрыть Scolect?';

  @override
  String get guardianExitDescription =>
      'Родительский контроль включён. После выхода лимиты и блокировка перестанут действовать; введите PIN-код опекуна, чтобы продолжить.';

  @override
  String get guardianAssistantLocked =>
      'Родительский контроль включён: ассистенты могут читать данные об использовании, но не могут ничего менять.';

  @override
  String get guardianLogQuit => 'Scolect закрыт через меню в трее';

  @override
  String guardianUnlockedRetry(int minutes) {
    return 'Разблокировано на $minutes мин. Повторите изменение.';
  }

  @override
  String get guardianAskMoreTimeTitle => 'Попросить ещё времени';

  @override
  String get guardianAskMoreTimeDescription =>
      'Отправляет запрос для только что заблокированного приложения. Опекун может выдать дополнительное время с помощью PIN-кода.';

  @override
  String get guardianAskMoreTimeAction => 'Попросить';

  @override
  String get guardianAskMoreTimeNone => 'Недавно ничего не блокировалось.';

  @override
  String guardianLogClockRestored(String amount) {
    return 'Время на часах восстановлено ($amount)';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'Расширение браузера пыталось ослабить лимит: $what';
  }

  @override
  String get trayClickTitle => 'Щелчок';

  @override
  String get trayClickDescription => 'Что делает левый щелчок по значку.';

  @override
  String get trayClickQuickView => 'Показать краткий обзор';

  @override
  String get trayClickOpenApp => 'Открыть Scolect';

  @override
  String get traySectionTitle => 'Значок в трее';

  @override
  String get trayPopupTitle => 'Всплывающий краткий обзор';

  @override
  String get trayPopupDescription =>
      'Краткая сводка за сегодня, открывается из значка в трее.';

  @override
  String get trayDoubleClickTitle => 'Двойной щелчок';

  @override
  String get trayDoubleClickDescription =>
      'Что делают два быстрых левых щелчка.';

  @override
  String get trayActionMenu => 'Показать меню';

  @override
  String get trayActionNone => 'Ничего не делать';

  @override
  String get trayOptions => 'Параметры';

  @override
  String get trayRightClickTitle => 'Правый щелчок';

  @override
  String get trayRightClickDescription =>
      'Меню или краткий обзор остаётся на одном из щелчков, чтобы всегда можно было выйти.';

  @override
  String get mcpToolGetTraySettings => 'Настройки значка в трее';

  @override
  String get mcpToolSetTraySettings => 'Изменить настройки значка в трее';

  @override
  String mcpChangeTraySettings(String details) {
    return 'Изменить настройки значка в трее: $details';
  }

  @override
  String trayUpdateTo(String version) {
    return 'Обновить до $version';
  }

  @override
  String get mcpUxTitle => 'Спросите ИИ-приложение о своём экранном времени';

  @override
  String get mcpUxIntro =>
      'Подключите Claude, Codex или Cursor и спрашивайте, например: «Сколько времени я провёл на YouTube на этой неделе?»';

  @override
  String get mcpUxEnableDescription =>
      'Подключиться могут только приложения, настроенные вами на этом компьютере. Scolect ничего не отправляет в интернет, но подключённое приложение может передавать прочитанное своему ИИ-провайдеру.';

  @override
  String get mcpUxOn =>
      'Включено. Не закрывайте Scolect, пока пользуетесь ИИ-приложением.';

  @override
  String get mcpUxOff => 'Выключено. Ни одно приложение ничего не видит.';

  @override
  String get mcpUxStartFailed =>
      'Scolect не смог запустить подключение. Возможно, мешает другая программа.';

  @override
  String get mcpUxFix => 'Исправить';

  @override
  String get mcpUxConnectTitle => '1. Подключите ИИ-приложение';

  @override
  String get mcpUxConnectHint =>
      'Выберите своё приложение — Scolect проведёт по шагам.';

  @override
  String get mcpUxOtherApp => 'Другое приложение';

  @override
  String get mcpUxAppNameHint => 'Название приложения, например Cursor';

  @override
  String get mcpUxNotUsedYet => 'Ещё не подключено';

  @override
  String get mcpUxSetup => 'Инструкция';

  @override
  String get mcpUxRemove => 'Удалить';

  @override
  String get mcpUxSeeTitle => '2. Выберите, что ему видно';

  @override
  String get mcpUxAppsHint => 'Какими программами и сколько вы пользуетесь.';

  @override
  String get mcpUxWebsitesHint => 'Какие сайты и как долго вы посещаете.';

  @override
  String get mcpUxFocusHint => 'Ваши сеансы фокусировки.';

  @override
  String get mcpUxLimitsHint => 'Установленные вами дневные лимиты.';

  @override
  String get mcpUxMorePrivate =>
      'Более личные данные. Выключены, пока вы их не включите.';

  @override
  String get mcpUxChangeTitle => '3. Может ли оно что-то менять?';

  @override
  String get mcpUxViewOnly => 'Нет, только смотреть';

  @override
  String get mcpUxViewOnlyHint => 'Отвечает на вопросы, но ничего не меняет.';

  @override
  String get mcpUxAskFirst => 'Да, но сначала спрашивать меня';

  @override
  String get mcpUxAskFirstHint =>
      'Может задавать лимиты, наводить порядок в категориях и запускать таймер. Вы одобряете изменения в Scolect, и большинство можно отменить.';

  @override
  String get mcpUxAdvanced => 'Дополнительные настройки';

  @override
  String get mcpUxAdvancedHint => 'Для обычного использования они не нужны.';

  @override
  String get mcpUxManual => 'Ручная настройка';

  @override
  String mcpUxDialogTitle(String app) {
    return 'Подключение $app';
  }

  @override
  String get mcpUxDesktop1 => 'Сохраните дополнение Scolect.';

  @override
  String get mcpUxSaveAddon => 'Сохранить дополнение';

  @override
  String get mcpUxDesktop2 =>
      'Откройте сохранённый файл — Claude Desktop предложит его установить.';

  @override
  String get mcpUxDesktop3 =>
      'Когда попросят токен Scolect, вставьте код доступа.';

  @override
  String mcpUxDesktopPort(String port) {
    return 'В поле порта укажите $port.';
  }

  @override
  String get mcpUxCopyCode => 'Скопировать код доступа';

  @override
  String get mcpUxTerm1 => 'Скопируйте команду настройки.';

  @override
  String get mcpUxCopyCommand => 'Скопировать команду';

  @override
  String get mcpUxTerm2 => 'Откройте терминал, вставьте и нажмите Enter.';

  @override
  String get mcpUxCopyStep => 'Скопируйте настройки.';

  @override
  String get mcpUxCopySettings => 'Скопировать настройки';

  @override
  String get mcpUxCodex2 =>
      'Добавьте первую часть в файл .codex/config.toml в домашней папке. Последнюю строку выполните в терминале.';

  @override
  String get mcpUxOther2 =>
      'В приложении откройте настройки MCP-серверов, добавьте сервер и вставьте.';

  @override
  String mcpUxRestart(String app) {
    return 'Закройте $app и откройте снова.';
  }

  @override
  String get mcpUxTry =>
      'Затем спросите: «Сколько экранного времени у меня сегодня?»';

  @override
  String get mcpUxPrivate =>
      'Код доступа — как пароль. Никому его не передавайте.';

  @override
  String get mcpUxShowDetails => 'Показать, что копируется';

  @override
  String get mcpUxWaiting => 'Ждём подключения приложения…';

  @override
  String get mcpUxSuccess =>
      'Подключено! Scolect получил запрос от приложения.';

  @override
  String get mcpUxNewCode => 'Создать новый код';

  @override
  String get exportIncludePrivateTitle =>
      'Включить приватные приложения и сайты';

  @override
  String get exportIncludePrivateOffDescription =>
      'Приватные элементы не входят ни в список, ни в итоги.';

  @override
  String get exportIncludePrivateWarning =>
      'Файл не защищён паролем. Любой, кто его откроет, увидит ваши приватные элементы.';

  @override
  String get exportIncludePrivateSetupHint =>
      'Чтобы включить приватные элементы, задайте пароль приватного режима в настройках.';

  @override
  String get exportPrivateOnlyNote =>
      'Вы просматриваете приватные элементы, поэтому в файле будут только они.';
}
