# ssssDeMoNssss_GOOD_TERMINAL

> 🎨 Превращает стандартный терминал Ubuntu в мощный, быстрый и красивый инструмент в стиле **Kali Linux** — с автодополнением, подсветкой синтаксиса, современными CLI и стильной тёмной темой. Один запуск — и ваш терминал уже не тот.

[![Ubuntu](https://img.shields.io/badge/Ubuntu-26.04.1-E95420?logo=ubuntu&logoColor=white)](https://ubuntu.com/)
[![Bash](https://img.shields.io/badge/Bash-5.x-4EAA25?logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Version](https://img.shields.io/badge/version-3.1.0-blue.svg)](CHANGELOG.md)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](#-вклад)
[![Keep a Changelog](https://img.shields.io/badge/keep%20a%20changelog-1.1.0-orange.svg)](https://keepachangelog.com/ru/1.1.0/)
[![SemVer](https://img.shields.io/badge/semver-2.0.0-blue.svg)](https://semver.org/lang/ru/)

---

## 📖 Содержание

- [📸 Скриншоты](#-скриншоты)
- [✨ Возможности](#-возможности)
- [📋 Требования](#-требования)
- [🚀 Установка](#-установка)
- [🎛️ Флаги командной строки](#%EF%B8%8F-флаги-командной-строки)
- [🎬 Что происходит при запуске](#-что-происходит-при-запуске)
- [⌨️ Горячие клавиши](#%EF%B8%8F-горячие-клавиши)
- [🎨 Настройка](#-настройка)
- [🗂️ Управление dotfiles через Stow](#%EF%B8%8F-управление-dotfiles-через-stow)
- [🛠️ Устранение неполадок](#%EF%B8%8F-устранение-неполадок)
- [🗑️ Удаление и откат](#%EF%B8%8F-удаление-и-откат)
- [📁 Структура репозитория](#-структура-репозитория)
- [📜 История версий](#-история-версий)
- [🤝 Вклад](#-вклад)
- [📄 Лицензия](#-лицензия)
- [🙏 Благодарности](#-благодарности)

---

## 📸 Скриншоты

### До установки — стандартный GNOME Terminal

![До установки — стандартный GNOME Terminal](screenshots/before.png)

Белый фон, моноширинный шрифт без лигатур, отсутствие подсказок при вводе, базовое автодополнение по `Tab`.

### После установки — Tilix + Zsh + Starship + kali-dark

![После установки — Tilix с темой kali-dark](screenshots/after.png)

- 🎨 Тёмная тема **kali-dark** (чёрный фон, зелёный текст)
- 💡 Серые подсказки **zsh-autosuggestions** прямо во время ввода
- 🌈 Подсветка синтаксиса **zsh-syntax-highlighting**
- 📊 Промпт **Starship** с Git-статусом и версиями языков
- 🔤 Шрифт **FiraCode Nerd Font** с лигатурами и иконками
- 📂 Вывод **eza** с иконками и группировкой каталогов

### GIF: автодополнение в действии

![Демонстрация автодополнения](screenshots/autosuggest.gif)

Ввод `git ch` → подсказка `git checkout`, нажатие `→` принимает её. Ввод `cd` → `zoxide` подсвечивает часто используемые каталоги. Ввод `ls` → `eza` выводит цветные иконки.

### GIF: исправление команд через thefuck

![Демонстрация thefuck](screenshots/thefuck.gif)

Ввод `gti status` → ошибка → `fuck` предлагает `git status` и выполняет её после подтверждения.

> 💡 **Как сделать свои скриншоты и GIF**
>
> - **Скриншоты:** `gnome-screenshot -w -f screenshots/after.png` (окно Tilix).
> - **GIF:** [Peek](https://github.com/phw/peek) (Linux) или [asciinema](https://asciinema.org/) + [svg-term](https://github.com/marionebl/svg-term-cli).
> - **Рекомендации по размеру:** PNG — ширина ≤ 1200 px, GIF — ≤ 5 МБ.
>
> ```
> screenshots/
> ├── before.png          # стандартный GNOME Terminal
> ├── after.png           # Tilix с темой kali-dark
> ├── autosuggest.gif     # демонстрация zsh-autosuggestions
> └── thefuck.gif         # демонстрация thefuck
> ```

---

## ✨ Возможности

| Возможность | Описание |
|---|---|
| 🖥️ **Tilix** | Современный тайловый терминал с вкладками, сплитами и поддержкой тем |
| 🐚 **Zsh + Oh My Zsh** | Более удобная оболочка с огромной экосистемой плагинов |
| 💡 **zsh-autosuggestions** | Автодополнение в стиле Kali: серые подсказки из истории и completion прямо во время ввода |
| 🌈 **zsh-syntax-highlighting** | Подсветка команд: корректные — зелёным, ошибки — красным |
| 🔍 **zsh-completions** | Расширенные правила автодополнения для популярных утилит |
| 🎨 **Тема Kali** | JSON-схема `kali-dark` (чёрный фон, зелёный текст, палитра из 16 цветов) |
| 🔤 **FiraCode Nerd Font** | Шрифт с лигатурами и иконками Powerline (устанавливается автоматически) |
| ⚡ **zoxide** | Умная замена `cd`: прыжок в каталог по части имени |
| 📂 **eza** | Современная замена `ls` с иконками и Git-интеграцией |
| 📄 **bat** | Замена `cat` с подсветкой синтаксиса и номерами строк |
| 🔎 **ripgrep** | Быстрая замена `grep`, уважает `.gitignore` |
| 🎯 **fzf** | Нечёткий поиск: история (`Ctrl+R`), файлы, процессы |
| 🔧 **thefuck** | Автоисправление опечаток в командах (`fuck` после ошибки) |
| 📖 **tldr** | Упрощённые man-страницы с примерами (через `tealdeer`) |
| 📊 **Starship** | Быстрый и информативный промпт с Git-статусом и версиями языков |
| 🕘 **Atuin** *(опционально)* | Синхронизируемая история команд на SQLite |
| 🧠 **Умная история** | 50 000 записей, без дублей, с общим доступом между сессиями |
| 🎛️ **Интерактивный режим** | Y/n-вопросы для каждого компонента — полный контроль |
| 🔁 **Идемпотентность** | Повторный запуск безопасен: ничего не перезаписывается без `--force` |
| 🔍 **`--dry-run`** | Предварительный просмотр всех действий без изменений |
| 📝 **Логирование** | Весь вывод дублируется в `~/.local/share/ssssDeMoNssss_GOOD_TERMINAL/install.log` |
| 🗂️ **GNU Stow** *(опционально)* | Управление dotfiles через симлинки для версионирования |

---

## 📋 Требования

- **ОС:** Ubuntu 26.04.1 (совместимо с 24.04+ и родственными Debian-based дистрибутивами)
- **Права:** обычный пользователь с `sudo` (запуск от `root` заблокирован)
- **Сеть:** доступ к репозиториям Ubuntu и GitHub
- **Пакеты, используемые скриптом:** `tilix`, `zsh`, `git`, `curl`, `wget`, `fontconfig`, `unzip`
- **Опционально:** `whiptail` (для `--whiptail`), `stow` (для `--stow`)

---

## 🚀 Установка

### Быстрый старт

```bash
# 1. Клонируйте репозиторий
git clone https://github.com/<your-username>/ssssDeMoNssss_GOOD_TERMINAL.git
cd ssssDeMoNssss_GOOD_TERMINAL

# 2. Сделайте скрипт исполняемым
chmod +x ssssDeMoNssss_GOOD_TERMINAL.sh

# 3. Запустите — интерактивный режим с Y/n-вопросами
./ssssDeMoNssss_GOOD_TERMINAL.sh
```

### Установка одной командой (без клонирования)

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/<your-username>/ssssDeMoNssss_GOOD_TERMINAL/main/ssssDeMoNssss_GOOD_TERMINAL.sh)
```

> ⚠️ **Важно:** всегда читайте скрипт перед запуском — особенно если скачиваете его из интернета. Используйте `--dry-run`, чтобы увидеть, что будет сделано.

### Предварительный просмотр без изменений

```bash
./ssssDeMoNssss_GOOD_TERMINAL.sh --dry-run
```

### Минимальная установка

```bash
# Только Zsh + Oh My Zsh + автодополнение, без CLI-инструментов и Tilix
./ssssDeMoNssss_GOOD_TERMINAL.sh --minimal --no-tilix
```

### После установки

```bash
# Перезагрузите текущую оболочку
source ~/.zshrc

# Или откройте новый терминал
tilix
```

---

## 🎛️ Флаги командной строки

| Флаг | Описание |
|---|---|
| `--dry-run` | Показать все действия без реальных изменений |
| `--yes` | Не задавать вопросов, принять значения по умолчанию |
| `--minimal` | Только Zsh + Oh My Zsh + автодополнение |
| `--no-tilix` | Не устанавливать Tilix и его тему |
| `--no-modern` | Не устанавливать современные CLI-инструменты |
| `--no-starship` | Не устанавливать Starship |
| `--with-atuin` | Установить atuin (синхронизируемая история) |
| `--fast-syntax` | Использовать `fast-syntax-highlighting` вместо `zsh-syntax-highlighting` |
| `--zsh-autocomplete` | Использовать `zsh-autocomplete` (as-you-type) вместо стандартного |
| `--fzf-tab` | Использовать `fzf-tab` (нечёткий поиск по `Tab`) |
| `--stow` | Управлять dotfiles через GNU Stow |
| `--force` | Перезаписать `~/.zshrc`, даже если он управляется скриптом |
| `--whiptail` | Использовать графическое меню whiptail вместо Y/n-вопросов |
| `--uninstall` | Частичный откат (восстановление `~/.zshrc`, удаление Oh My Zsh) |
| `--help` | Показать справку |

**Пример:** установить всё, кроме Tilix, с Atuin и быстрой подсветкой:

```bash
./ssssDeMoNssss_GOOD_TERMINAL.sh --no-tilix --with-atuin --fast-syntax --yes
```

---

## 🎬 Что происходит при запуске

Скрипт выполняется последовательно с `set -euo pipefail` — при любой ошибке он останавливается.

1. **Проверка прав** — отказывается запускаться от `root`.
2. **Проверка ОС** — предупреждает, если система не Ubuntu.
3. **Интерактивный режим** (Y/n-вопросы) — если не передан `--yes` и нет компонентных флагов.
4. **Обновление пакетов** — `sudo apt update`.
5. **Установка Tilix, Zsh, Git, Curl, Wget, Fontconfig, Unzip.**
6. **Установка Oh My Zsh** (если ещё не установлен).
7. **Клонирование плагинов Zsh:** `zsh-autosuggestions`, `zsh-syntax-highlighting` (или `fast-syntax-highlighting`), `zsh-completions`, опционально `zsh-autocomplete`, `fzf-tab`.
8. **Установка шрифта FiraCode Nerd Font** в `~/.local/share/fonts`.
9. **Современные CLI:** `zoxide`, `eza`, `bat`, `ripgrep`, `fzf`, `thefuck`, `tldr` (через `tealdeer`), `starship` (если не `--minimal`/`--no-modern`).
10. **JSON-тема Tilix** `kali-dark.json` → `~/.config/tilix/schemes/` + применение через `gsettings`.
11. **Конфигурация Starship** → `~/.config/starship.toml` с пресетом.
12. **Резервная копия `~/.zshrc`** (`.bak.YYYY-MM-DD_HH-MM-SS`) и запись новой конфигурации с маркером `# Managed by ssssDeMoNssss_GOOD_TERMINAL`.
13. **Смена оболочки по умолчанию** на Zsh через `chsh`.
14. **Детальная сводка** «что изменилось»: количество установленных пакетов/плагинов/CLI, список изменений, путь к бэкапу.

Все действия логируются в `~/.local/share/ssssDeMoNssss_GOOD_TERMINAL/install.log`.

---

## ⌨️ Горячие клавиши после установки

| Клавиши | Действие |
|---|---|
| `→` (стрелка вправо) | Принять подсказку автодополнения (полностью или по символу) |
| `Space` (пробел) | Принять подсказку целиком |
| `Ctrl` + `R` | Поиск по истории команд (или Atuin, если установлен) |
| `Tab` / `Tab Tab` | Дополнение с меню выбора |
| `↑` / `↓` | Навигация по истории и меню автодополнения |
| `fuck` | Автоисправление последней неудачной команды (thefuck) |

---

## 🎨 Настройка

### Сделать Tilix терминалом по умолчанию

```bash
sudo update-alternatives --set x-terminal-emulator /usr/bin/tilix
```

### Изменить тему или шрифт Tilix

Скрипт создаёт JSON-схему `~/.config/tilix/schemes/kali-dark.json`. Отредактируйте её, затем выберите в Tilix:

`Настройки → Профили → Цвета → Пользовательская схема → Kali Dark`

### Настроить Zsh

Все параметры Zsh — в `~/.zshrc`. Ключевые блоки:

```bash
# Цвет подсказок автодополнения
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#666666"

# Стратегия подсказок
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# Тема Oh My Zsh (если не используется Starship)
ZSH_THEME="robbyrussell"
```

### Настроить Starship

```bash
# Интерактивный мастер настройки
starship configure

# Или отредактировать ~/.config/starship.toml вручную
nano ~/.config/starship.toml
```

### Переключиться на Powerlevel10k (альтернатива Starship)

```bash
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

В `~/.zshrc`: заменить `ZSH_THEME="robbyrussell"` на `ZSH_THEME="powerlevel10k/powerlevel10k"`. Шрифт **FiraCode Nerd Font**, установленный скриптом, полностью поддерживает иконки p10k.

---

## 🗂️ Управление dotfiles через Stow

Флаг `--stow` создаёт симлинки из репозитория в домашний каталог вместо прямой записи. Это позволяет версионировать `~/.zshrc` и другие конфиги в Git.

**Структура репозитория для Stow:**

```
ssssDeMoNssss_GOOD_TERMINAL/
├── zsh/
│   └── .zshrc                    # управляется через stow
├── tilix/
│   └── .config/tilix/schemes/
│       └── kali-dark.json
└── starship/
    └── .config/starship.toml
```

**Использование:**

```bash
# Из клонированного репозитория
./ssssDeMoNssss_GOOD_TERMINAL.sh --stow

# Проверить симлинки
ls -la ~/.zshrc   # → укажет на репозиторий
```

При `--uninstall --stow` симлинки удаляются, но исходные файлы в репозитории остаются.

---

## 🛠️ Устранение неполадок

<details>
<summary><b>Автодополнение не работает</b></summary>

1. Убедитесь, что запущена именно Zsh: `echo $SHELL` должен показать путь к `zsh`.
2. Проверьте плагины: `ls ~/.oh-my-zsh/custom/plugins/`.
3. Перезагрузите конфигурацию: `source ~/.zshrc`.
4. Проверьте, что `zsh-autosuggestions` есть в списке `plugins` в `~/.zshrc`.
</details>

<details>
<summary><b>Шрифт FiraCode не отображается в Tilix</b></summary>

1. Проверьте установку: `fc-list | grep -i firacode`.
2. В Tilix: `Настройки → Профиль → Шрифт` — выберите `FiraCode Nerd Font`.
3. Если шрифта нет — выполните `fc-cache -f -v` и перезапустите Tilix.
4. Пакет шрифта можно скачать вручную: [Nerd Fonts Releases](https://github.com/ryanoasis/nerd-fonts/releases/latest).
</details>

<details>
<summary><b>Цвета профиля Tilix не применились</b></summary>

`gsettings` применяется только если профиль существует. Откройте Tilix хотя бы один раз, затем запустите скрипт повторно или настройте вручную:

```bash
gsettings set com.gexperts.Tilix.Profile background-color '#000000'
gsettings set com.gexperts.Tilix.Profile foreground-color '#00ff00'
```
</details>

<details>
<summary><b>Ошибка "chsh: PAM: Authentication failure"</b></summary>

Введите пароль корректно. Если проблема сохраняется — смените оболочку через sudo:

```bash
sudo chsh -s "$(command -v zsh)" "$USER"
```
</details>

<details>
<summary><b>"Скрипт не запускается от root"</b></summary>

Это сделано намеренно — иначе конфигурация установится в `/root/.zshrc`, а не в ваш домашний каталог. Запускайте от обычного пользователя.
</details>

<details>
<summary><b>Пакет <code>starship</code> не найден в репозитории</b></summary>

На старых версиях Ubuntu (≤ 24.04) `starship` может отсутствовать в официальных репозиториях. Установите вручную:

```bash
curl -sS https://starship.rs/install.sh | sh
```

Или используйте флаг `--no-starship` для отказа от установки.
</details>

<details>
<summary><b>Конфликт между zsh-autocomplete и fzf-tab</b></summary>

Эти два плагина используют схожие механизмы завершения и могут конфликтовать. Используйте **только один** из них:

```bash
# Только fzf-tab
./ssssDeMoNssss_GOOD_TERMINAL.sh --fzf-tab --force

# Только zsh-autocomplete
./ssssDeMoNssss_GOOD_TERMINAL.sh --zsh-autocomplete --force
```
</details>

<details>
<summary><b>Хочу увидеть, что будет сделано, без изменений</b></summary>

```bash
./ssssDeMoNssss_GOOD_TERMINAL.sh --dry-run
```

Скрипт покажет все команды, но ничего не выполнит. Полный лог также сохраняется в `~/.local/share/ssssDeMoNssss_GOOD_TERMINAL/install.log`.
</details>

---

## 🗑️ Удаление и откат

Скрипт **не удаляет системные пакеты автоматически**, чтобы не сломать систему. Для частичного отката конфигурации:

```bash
./ssssDeMoNssss_GOOD_TERMINAL.sh --uninstall
```

Что делает `--uninstall`:

- ✅ Восстанавливает `~/.zshrc` из последнего бэкапа (`.bak.*`)
- ✅ Удаляет `~/.oh-my-zsh` и все плагины
- ✅ Удаляет шрифты FiraCode из `~/.local/share/fonts`
- ✅ Удаляет JSON-тему Tilix `kali-dark.json`
- ✅ Удаляет симлинки Stow (если использовался `--stow`)
- ❌ **Не удаляет** системные пакеты (`tilix`, `zsh`, `eza` и т.д.)

**Полный откат системы вручную:**

```bash
# Вернуть Bash как оболочку по умолчанию
chsh -s /bin/bash

# Удалить пакеты (если больше не нужны)
sudo apt remove --purge tilix zsh zoxide eza bat ripgrep fzf thefuck tealdeer starship atuin

# Удалить конфигурацию, созданную скриптом
rm -rf ~/.config/starship.toml ~/.config/tilix/schemes/kali-dark.json
rm -rf ~/.local/share/ssssDeMoNssss_GOOD_TERMINAL
```

---

## 📁 Структура репозитория

```
ssssDeMoNssss_GOOD_TERMINAL/
├── ssssDeMoNssss_GOOD_TERMINAL.sh    # Основной скрипт установки
├── README.md                          # Этот файл
├── CHANGELOG.md                       # История версий
├── LICENSE                            # MIT-лицензия
├── screenshots/                       # Скриншоты и GIF
│   ├── before.png
│   ├── after.png
│   ├── autosuggest.gif
│   └── thefuck.gif
└── examples/                          # (опционально) примеры конфигов
    ├── zshrc.example
    ├── starship.toml.example
    └── kali-dark.json
```

---

## 📜 История версий

Полная история изменений — в [CHANGELOG.md](CHANGELOG.md).

Краткая хронология:

| Версия | Дата | Ключевое |
|---|---|---|
| **3.1.0** | 2026-12-10 | Y/n-вопросы по умолчанию, детальная сводка, `CHANGELOG.md`, секция скриншотов в README |
| **3.0.0** | 2026-12-10 | Интерактивное меню whiptail, GNU Stow, `zsh-autocomplete` / `fzf-tab`, Starship preset, расширенный `--uninstall` |
| **2.0.0** | 2026-12-10 | Флаги `--dry-run`, `--minimal`, `--uninstall`; логирование; JSON-тема Tilix; современные CLI; Starship |
| **1.0.0** | 2026-12-10 | Базовый скрипт: Tilix + Zsh + Oh My Zsh + автодополнение |

Проект следует [Semantic Versioning](https://semver.org/lang/ru/): `MAJOR.MINOR.PATCH`.

---

## 🤝 Вклад

Pull-request'ы и issue приветствуются! Если у вас есть идеи по улучшению:

1. Форкните репозиторий.
2. Создайте ветку: `git checkout -b feature/my-improvement`.
3. Закоммитьте изменения: `git commit -m "Add: my improvement"`.
4. Запушьте: `git push origin feature/my-improvement`.
5. Откройте Pull Request.

**Приветствуется:**

- 🐛 Исправления багов и ошибок в bash
- 🧪 Тесты через [bats-core](https://github.com/bats-core/bats-core)
- 🐧 Поддержка других дистрибутивов (Fedora, Arch, openSUSE)
- 📚 Улучшения документации и переводы
- 🎨 Новые темы Tilix и пресеты Starship
- 🖼️ Скриншоты и GIF-демонстрации

**Прежде чем открыть PR:**

- ✅ Прогоните скрипт через `shellcheck ssssDeMoNssss_GOOD_TERMINAL.sh`
- ✅ Убедитесь в идемпотентности (запустите дважды)
- ✅ Обновите `CHANGELOG.md` в секции `[Unreleased]`

### Сообщения об ошибках

При открытии issue приложите:

- Версию Ubuntu (`lsb_release -a`)
- Версию скрипта (`./ssssDeMoNssss_GOOD_TERMINAL.sh --help | head -3`)
- Вывод с `--dry-run`, если ошибка воспроизводится
- Лог из `~/.local/share/ssssDeMoNssss_GOOD_TERMINAL/install.log`

---

## 📄 Лицензия

Распространяется под лицензией **MIT**. См. файл [LICENSE](LICENSE).

```
MIT License

Copyright (c) 2026 sDeMoNs

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 🙏 Благодарности

Проект построен на плечах гигантов:

- [Tilix](https://gnunn1.github.io/tilix-web/) — тайловый терминал для GNOME
- [Oh My Zsh](https://ohmyz.sh/) — фреймворк для Zsh
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) — подсказки в стиле Fish/Kali
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) — подсветка синтаксиса
- [zsh-completions](https://github.com/zsh-users/zsh-completions) — расширенные completion
- [fast-syntax-highlighting](https://github.com/zdharma-continuum/fast-syntax-highlighting) — быстрая подсветка
- [Nerd Fonts](https://www.nerdfonts.com/) — FiraCode Nerd Font
- [Starship](https://starship.rs/) — кроссплатформенный промпт
- [zoxide](https://github.com/ajeetdsouza/zoxide) — умная навигация по каталогам
- [eza](https://github.com/eza-community/eza) — современный `ls`
- [bat](https://github.com/sharkdp/bat) — современный `cat`
- [ripgrep](https://github.com/BurntSushi/ripgrep) — быстрый `grep`
- [fzf](https://github.com/junegunn/fzf) — нечёткий поиск
- [thefuck](https://github.com/nvbn/thefuck) — автокоррекция команд
- [tealdeer](https://github.com/dbrgn/tealdeer) — быстрый `tldr`
- [atuin](https://github.com/atuinsh/atuin) — синхронизируемая история
- Сообществу **Kali Linux** — за вдохновение ✨

---

## ⭐ Поддержите проект

Если скрипт оказался полезен — поставьте ⭐ на GitHub! Это помогает проекту развиваться и мотивирует автора.

**Нашли баг?** [Откройте issue](../../issues/new).
**Есть идея?** [Начните обсуждение](../../discussions).
**Хотите помочь?** См. [раздел «Вклад»](#-вклад).

---

<div align="center">

**[⬆️ Наверх](#ssssdemonстранно_good_terminal)**

Сделано с ❤️ для сообщества Ubuntu и всех, кто любит красивый терминал.

</div>
```

Обратите внимание: замените `<your-username>` в ссылках на ваш GitHub-логин, а также переименуйте сам файл скрипта в `ssssDeMoNssss_GOOD_TERMINAL.sh` (и поправьте `SCRIPT_NAME` внутри), если хотите полной консистентности имён. README же просто называется `README.md` — так его распознаёт GitHub.