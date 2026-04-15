# Kuper Price Calculator

A Chromium extension that enhances shopping on kuper.ru by displaying price per kilogram/liter for products.

## Features
- Automatically calculates and displays price per kilogram/liter
- Works on kuper.ru product listings and cards

## Development install (unpacked)
1. Clone this repository.
2. Open a Chromium browser and go to the extensions page:
   - Chrome: `chrome://extensions/`
   - Edge: `edge://extensions/`
3. Enable **Developer mode**.
4. Click **Load unpacked** and select this repository folder.

## Build a packed extension (ZIP)
This repo now includes a packaging script:

```bash
bash scripts/pack-extension.sh
```

It creates a distributable ZIP in `dist/`, for example:

`dist/kuper-price-calculator-1.0-edge.zip`

You can also choose a custom output directory:

```bash
bash scripts/pack-extension.sh /path/to/output
```

## Microsoft Edge notes (desktop + Android)
- **Edge Desktop**: use unpacked mode (`edge://extensions`) for local testing, or upload the ZIP to your extension publishing flow.
- **Edge Android**: local sideloading of arbitrary unpacked/ZIP extensions is generally not available in stable builds. If you target Android Edge, distribution typically requires Edge's supported extension channels (for example, approved/published add-ons).

## Contributing
Contributions are welcome. Open an issue or a pull request.

## License
MIT

---

# Калькулятор цен Kuper

Расширение для Chromium-браузеров, которое показывает цену за килограмм/литр на kuper.ru.

## Возможности
- Автоматически считает и показывает цену за кг/л
- Работает на карточках товаров kuper.ru

## Установка для разработки (распакованное расширение)
1. Клонируйте репозиторий.
2. Откройте страницу расширений:
   - Chrome: `chrome://extensions/`
   - Edge: `edge://extensions/`
3. Включите **Режим разработчика**.
4. Нажмите **Загрузить распакованное** и выберите папку репозитория.

## Сборка упакованного расширения (ZIP)

```bash
bash scripts/pack-extension.sh
```

Архив появится в `dist/`, например:

`dist/kuper-price-calculator-1.0-edge.zip`

Можно указать свою папку вывода:

```bash
bash scripts/pack-extension.sh /path/to/output
```

## Edge (desktop + Android)
- **Edge на ПК**: для локальной проверки используйте `edge://extensions` и загрузку распакованного расширения; ZIP можно использовать для публикации.
- **Edge на Android**: в стабильных версиях обычно нельзя локально установить произвольное ZIP/распакованное расширение. Для Android Edge обычно нужен поддерживаемый канал распространения (например, опубликованный add-on).
