#import "/components.typ": *

#title[Примечания к релизам]

История релизов всего набора, от самых новых к старым. У каждого приложения также есть собственный список изменений: #link("/docs/core/changelog")[Core], #link("/docs/bar/changelog")[Bar], #link("/docs/screen-capture/changelog")[Screen Capture], #link("/docs/launcher/changelog")[Launcher], #link("/docs/settings/changelog")[Settings].

= 2026-12-16

== Remy'a Screen Capture v0.6.0 #badge("beta", "Beta")

- Измеряйте расстояния и площади экранной линейкой. Выберите микрофон перед записью, задайте имена файлов скриншотов по шаблону и добавляйте аннотации прожекторами и скруглёнными прямоугольниками.
- Некорректные настройки сообщаются до начала захвата.
- Требуется Core `v0.5.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[Примечания к релизу], #link("/docs/screen-capture")[Документация Screen Capture]

== Remy'a Launcher v0.3.0 #badge("beta", "Beta")

- Арифметика дат, тип вычисления, который можно закрепить, и история калькулятора, которая остаётся закреплённой. Результаты файлов используют общие значки и предпросмотр SVG и растровых изображений.
- Требуется Core `v0.5.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[Примечания к релизу], #link("/docs/launcher")[Документация Launcher]

== Remy'a Bar v0.5.0 #badge("beta", "Beta")

- Предпросмотр окон с плашки рабочего пространства и перетаскивание их на другое рабочее пространство. Полка показывает предпросмотр файла, а почасовой прогноз строит график осадков вместе с температурой.
- Плитка Быстрых настроек открывает экранную линейку, если установлен Screen Capture 0.6.0. Если в настройках Bar уже есть таблица `[actions]`, добавьте `ruler = ""`.
- Требуется Core `v0.5.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[Примечания к релизу], #link("/docs/bar")[Документация Bar]

== Remy'a Core v0.5.0 #badge("beta", "Beta")

- Управляемые снимки следуют проверенному изменению системы, не записывая его обратно на рабочий стол. Ожидающие подтверждения и неудачные записи остаются на месте.
- Общие темы кода, значки файлов Material и предпросмотр изображений. Изменённые регистрации приложений применяются при следующем запросе.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[Примечания к релизу], #link("/docs/core")[Документация Core]

= 2026-12-14

== Remy'a Settings v0.1.0-dev.20261214.0 #badge("dev", "Dev")

- Общие темы кода для светлого и тёмного оформления и более простое уведомление, когда сохранённые настройки расходятся с системой.
- Требуется Core `v0.5.0`. #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[Примечания к релизу], #link("/docs/settings")[Документация Settings]

= 2026-12-05

== Remy'a Bar v0.4.1 #badge("beta", "Beta")

- Исправлена работа плиток «Запись экрана» и «Пипетка цвета» в Быстрых настройках со Screen Capture v0.5.0.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[Примечания к релизу], #link("/docs/bar")[Документация Bar]

== Remy'a Screen Capture v0.5.0 #badge("beta", "Beta")

- Режимы захвата текста и QR, прямой снимок экрана под указателем и выбор цвета в редакторе аннотаций.
- *Критическое изменение:* `--record` и `--color-picker` теперь подкоманды `record` и `color`. Обновите скрипты и горячие клавиши Hyprland. `--settings` и `--background` остаются прежними.
- Требуется Core `v0.4.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[Примечания к релизу], #link("/docs/screen-capture")[Документация Screen Capture]

== Remy'a Launcher v0.2.0 #badge("beta", "Beta")

- Приложения, файлы, закладки и история браузера используют одно ранжирование. Нажмите правой кнопкой по результату, чтобы открыть его действия. Символы используют тот же поиск, что и эмодзи.
- Требуется Core `v0.4.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[Примечания к релизу], #link("/docs/launcher")[Документация Launcher]

== Remy'a Bar v0.4.0 #badge("beta", "Beta")

- Таймеры, будильники и секундомер, а также полка для файлов, текста и новых загрузок.
- Команды для уже запущенной панели (`timer`, `stopwatch`, `shelf`), общие форматы времени и даты и отсутствие предела на число закреплённых ИИ-провайдеров.
- Требуется Core `v0.4.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[Примечания к релизу], #link("/docs/bar")[Документация Bar]

== Remy'a Settings v0.1.0-dev.20261204.0 #badge("dev", "Dev")

- Страницы ключей доступа и киоска, общие настройки шрифтов и времени, а также клавиатурная навигация в поиске и между страницами.
- Профили и порты звуковых устройств, правила версий AppImage и более понятные разделы дисплея.
- Требуется Core `v0.4.0`. #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[Примечания к релизу], #link("/docs/settings")[Документация Settings]

== Remy'a Core v0.4.0 #badge("beta", "Beta")

- Общие шрифты и форматы времени, ранжированный поиск настроек, passkey на USB-ключах безопасности и сессии киоска с одним приложением.
- Фоновый сервис использует меньше памяти после reload.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[Примечания к релизу], #link("/docs/core")[Документация Core]

= 2026-11-28

== Remy'a Screen Capture v0.4.2 #badge("beta", "Beta")

- Смена расположения дисплеев или закрытие выделения снимает блокировку захвата, чтобы мог начаться следующий скриншот.
- Требуется Core `v0.3.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[Примечания к релизу], #link("/docs/screen-capture")[Документация Screen Capture]

= 2026-11-27

== Remy'a Launcher v0.1.1 #badge("beta", "Beta")

- В резидентном режиме первое нажатие клавиши после повторного открытия Launcher больше не теряется.
- Требуется Core `v0.3.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[Примечания к релизу], #link("/docs/launcher")[Документация Launcher]

== Remy'a Screen Capture v0.4.1 #badge("beta", "Beta")

- В резидентном режиме горячая клавиша скриншота могла показать предыдущее выделение и его кнопки действий.
- Требуется Core `v0.3.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[Примечания к релизу], #link("/docs/screen-capture")[Документация Screen Capture]

== Remy'a Screen Capture v0.4.0 #badge("beta", "Beta")

- Опциональный резидентный запуск (`--background`) и новая страница настроек *Запуск*.
- Более чёткие превью на нескольких мониторах, выделенный режим пипетки цвета, перетаскивание области с ограничением по экрану и подсказками курсора рядом с лупой, быстрые действия *Копировать* / *Редактировать* / *Сканировать QR* после выделения и пристыкованная ручка панели записи.
- Требуется Core `v0.3.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[Примечания к релизу], #link("/docs/screen-capture")[Документация Screen Capture]

== Remy'a Launcher v0.1.0 #badge("beta", "Beta")

- Перешёл из Dev в Beta, появились бинарный и исходный пакеты в AUR (`remya-launcher-bin`, `remya-launcher`).
- Настраиваемый резидентный запуск (`top.remya.launcher.gui.service`), прямой режим символов (`--characters`), химические расчёты молярной массы и концентрации, сохраняемые фавиконки веб-истории и унифицированные элементы управления настройками MD3E.
- Требуется Core `v0.3.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[Примечания к релизу], #link("/docs/launcher")[Документация Launcher]

== Remy'a Bar v0.3.0 #badge("beta", "Beta")

- Капсула погоды и панель прогноза, Google Календарь и Google Задачи (только чтение для календаря) в карточке часов, а также опциональный аккаунт Google и синхронизация аватара.
- Обновлённые строчные настройки макета, параметры обновления и истории карточки системы, обновлённые сгруппированные уведомления с выбором стороны алертов и очисткой критических уведомлений, перетаскиваемые OSD-ползунки громкости/яркости с затемнением по каждому выводу, а также ярлыки Launcher в Быстрых настройках и на экране.
- Требуется Core `v0.3.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[Примечания к релизу], #link("/docs/bar")[Документация Bar]

== Remy'a Settings v0.1.0-dev.20261126.0 #badge("dev", "Dev")

- Внедрены единые элементы выбора MD3E из `remya_ui`, синхронизированы зависимости предпросмотра камеры с Core `v0.3.0` и добавлена поддержка оболочки разработки NixOS.
- Требуется Core `v0.3.0`. #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[Примечания к релизу], #link("/docs/settings")[Документация Settings]

== Remy'a Core v0.3.0 #badge("beta", "Beta")

- Общая авторизация аккаунта Google с хранением в системной связке ключей, синхронизация аватара Google и поддержка Google Календаря (только чтение) и Google Задач в демоне, D-Bus API и CLI.
- Затемнение дисплея по отдельным выводам с безопасными нижними порогами яркости и единые элементы выбора MD3E в `remya_ui`.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[Примечания к релизу], #link("/docs/core")[Документация Core]

= 2026-11-18

== Remy'a Bar v0.2.1 #badge("beta", "Beta")

- Индикаторы громкости, отключения звука и яркости теперь отображаются и в полноэкранном режиме приложений.
- Требуется Core `v0.2.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[Примечания к релизу], #link("/docs/bar")[Документация Bar]

== Remy'a Screen Capture v0.3.0 #badge("beta", "Beta")

- Общая тема Material теперь применяется ещё до открытия окон захвата, редактора и настроек.
- Более плавное редактирование изображений, покадровая перемотка и обрезка в видеоредакторе, переключатели аудио в элементах управления записью, более быстрое перетаскивание панели инструментов и таймауты, чтобы зависший шаг захвата не блокировал приложение.
- Требуется Core `v0.2.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[Примечания к релизу], #link("/docs/screen-capture")[Документация Screen Capture]

== Remy'a Launcher v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- Первый версионированный релиз разработки: приложения, поиск файлов (по имени и содержимому, с превью и действиями), веб-поиск с опциональными закладками и историей браузера, переключатель окон, калькулятор, офлайн-эмодзи (Emoji 18) и символы, а также история буфера обмена.
- Требуется Core `v0.2.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[Примечания к релизу], #link("/docs/launcher")[Документация Launcher]

== Remy'a Bar v0.2.0 #badge("beta", "Beta")

- Панель теперь можно размещать сверху или снизу экрана (*Настройки Bar → Макет*) с анимированной сменой расположения.
- Редактирование общей темы Material и фото профиля, анимированные индикаторы громкости и яркости, а также восстановление при повторном подключении дисплея.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[Примечания к релизу], #link("/docs/bar")[Документация Bar]

== Remy'a Settings v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- Редактирование общей темы Material и фото профиля, выбор дисплея для сенсорного экрана и просмотр статуса шифрования диска (только чтение).
- Более надёжное обновление текущих системных значений и значков приложений.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[Примечания к релизу], #link("/docs/settings")[Документация Settings]

== Remy'a Core v0.2.0 #badge("beta", "Beta")

- Общая тема Material и фото профиля для всех приложений, привязка сенсорных экранов к дисплеям, просмотр статуса шифрования диска (только чтение), таймауты на запросах учётных данных и автоматическое переподключение приложений.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[Примечания к релизу], #link("/docs/core")[Документация Core]

= 2026-11-14

== Remy'a Screen Capture v0.2.0 #badge("beta", "Beta")

- Отдельное окно настроек, а экран теперь замораживается на время открытия оверлея захвата.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[Примечания к релизу]

== Remy'a Bar v0.1.0 #badge("beta", "Beta")

- Первая бета, теперь на базе Core, с собственным окном настроек и экранными индикаторами системных событий.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[Примечания к релизу]

== Remy'a Settings v0.1.0-dev.20261114.0 #badge("dev", "Dev")

- Пересобрано на базе Core: Settings теперь представляет собой лёгкое окно, которое можно закрыть в любой момент, и отображает список установленных приложений Remy'a.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[Примечания к релизу]

== Remy'a Core v0.1.0 #badge("beta", "Beta")

- Первая бета общего фонового сервиса с инструментом командной строки `remya` и помощником обновления системы.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[Примечания к релизу]

= 2026-11-13

== Remy'a Screen Capture v0.1.0 #badge("beta", "Beta")

- Первая бета: скриншоты области, окна и с прокруткой, редактор аннотаций, запись экрана с рисованием в реальном времени, обрезка и экспорт видео, а также пипетка цвета.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[Примечания к релизу]

== Remy'a Settings v0.1.0-dev.20261113.0 #badge("dev", "Dev")

- Управление принтерами, правила окон Hyprland и переменные сессии, размещение экранных индикаторов и настройки буфера обмена Launcher.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[Примечания к релизу]

= 2026-11-11

== Remy'a Bar v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- История уведомлений, сохраняющаяся после перезапуска, кольца и карточка использования ИИ CodexBar, а также восстановление после изменения дисплеев или выхода из сна.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[Примечания к релизу]

== Remy'a Settings v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- Обновлённая страница ИИ, больше настроек рабочего стола, внешнего вида и языка, а также более безопасная установка пакетов тем.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[Примечания к релизу]

= 2026-11-09

== Remy'a Bar v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- Первое превью разработки: панель на каждом мониторе с рабочими пространствами, медиа, треем, часами, карточками питания и ресурсов, статистикой NVIDIA GPU и Быстрыми настройками.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[Примечания к релизу]

== Remy'a Settings v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- Первое превью разработки, охватывающее дисплеи, фон, питание, устройства ввода, темы и многозадачность.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[Примечания к релизу]
