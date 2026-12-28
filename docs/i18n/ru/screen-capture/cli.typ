#import "/components.typ": *

#title[Командная строка]

Исполняемый файл — `remya_screen_capture`, устанавливается в `~/.local/bin`. Действия захвата — это подкоманды. Без команды Screen Capture открывает режим области. `--record`, `--color-picker` и `--mode color` больше не принимаются.

#table(
  columns: 2,
  table.header([Команда], [Действие]),
  [`remya_screen_capture` / `region`], [Открыть оверлей области. Проведите левой кнопкой, затем Копировать, Редактировать или С прокруткой. Прокрутка может быть автоматической или ручной. Щелчок копирует весь экран.],
  [`remya_screen_capture window`], [Открыть оверлей в режиме окна.],
  [`remya_screen_capture text`], [Выделить область и скопировать её текст или нажать на окно.],
  [`remya_screen_capture qr`], [Выделить область и сканировать её QR-коды или нажать на окно.],
  [`remya_screen_capture screen`], [Снять экран под указателем и показать панель результата. Без оверлея выделения.],
  [`remya_screen_capture record`], [Открыть выбор области записи или переключить активную сессию записи.],
  [`remya_screen_capture color`], [Запустить сразу в режиме пипетки цвета.],
  [`remya_screen_capture ruler`], [Измерить расстояния и площади на экране под указателем.],
  [`remya_screen_capture --settings [page]`], [Открыть настройки, при необходимости на странице: `recording`, `color-picker`, `text-recognition`, `screenshot`, `startup`, `language` или `material-theme`.],
  [`remya_screen_capture --background`], [Запустить резидентный прогретый процесс, используемый `top.remya.screen_capture.gui.service`, когда включён быстрый запуск.],
)

`--background` нельзя сочетать с командой или `--settings`. Неизвестная команда или страница настроек завершается со статусом 64.
