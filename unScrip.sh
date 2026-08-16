#!/bin/bash

# 1. Проверка, запущен ли Xcode, и его принудительное закрытие
echo "Закрываем Xcode, если он запущен..."
osascript -e 'tell application "Xcode" to quit' &> /dev/null
sleep 2

# 2. Удаление самого приложения Xcode
echo "Удаляем Xcode.app..."
sudo rm -rf /Applications/Xcode.app

# 3. Удаление кэшей и файлов предпочтений
echo "Удаляем кэши и настройки..."
rm -rf ~/Library/Caches/com.apple.dt.Xcode
rm -rf ~/Library/Preferences/com.apple.dt.Xcode.plist
sudo rm -rf /Library/Preferences/com.apple.dt.Xcode.plist

# 4. Удаление данных разработчика (симуляторы, DerivedData и т.д.)
echo "Удаляем данные разработчика (симуляторы, производные данные)..."
sudo rm -rf ~/Library/Developer
sudo rm -rf ~/Library/Developer/Xcode
sudo rm -rf ~/Library/Developer/CoreSimulator
rm -rf ~/Library/Application\ Support/Xcode

# 5. (Опционально) Удаление системных квитанций установки
echo "Удаляем системные квитанции..."
sudo rm -f /System/Library/Receipts/com.apple.pkg.XcodeExtensionSupport.bom
sudo rm -f /System/Library/Receipts/com.apple.pkg.XcodeExtensionSupport.plist
sudo rm -f /System/Library/Receipts/com.apple.pkg.XcodeSystemResources.bom
sudo rm -f /System/Library/Receipts/com.apple.pkg.XcodeSystemResources.plist
sudo rm -f /private/var/db/receipts/com.apple.pkg.Xcode.bom

# 6. (Опционально) Сброс пути к Command Line Tools
echo "Сбрасываем путь к Command Line Tools (если они установлены)..."
sudo xcode-select --reset 2> /dev/null

echo "✅ Удаление Xcode завершено."