#!/bin/bash

echo "Закрываем Xcode..."
osascript -e 'tell application "Xcode" to quit' &> /dev/null
sleep 2

echo "Удаляем Xcode.app..."
sudo rm -rf /Applications/Xcode.app

echo "Удаляем пользовательские и системные настройки, кэши..."
rm -rf ~/Library/Caches/com.apple.dt.Xcode
rm -rf ~/Library/Preferences/com.apple.dt.Xcode.plist
sudo rm -rf /Library/Preferences/com.apple.dt.Xcode.plist

echo "Удаляем данные разработчика (симуляторы, производные данные)..."
sudo rm -rf ~/Library/Developer
sudo rm -rf ~/Library/Developer/Xcode
sudo rm -rf ~/Library/Developer/CoreSimulator
rm -rf ~/Library/Application\ Support/Xcode

echo "Удаляем профили подготовки (если есть)..."
rm -rf ~/Library/MobileDevice/Provisioning\ Profiles

echo "Удаляем сохранённое состояние окон..."
rm -rf ~/Library/Saved\ Application\ State/com.apple.dt.Xcode.savedState

echo "Очищаем системный кэш иконок (опционально)..."
sudo rm -rf /Library/Caches/com.apple.iconservices
rm -rf ~/Library/Caches/com.apple.iconservices

echo "Удаляем системные квитанции..."
sudo rm -f /System/Library/Receipts/com.apple.pkg.XcodeExtensionSupport.bom
sudo rm -f /System/Library/Receipts/com.apple.pkg.XcodeExtensionSupport.plist
sudo rm -f /System/Library/Receipts/com.apple.pkg.XcodeSystemResources.bom
sudo rm -f /System/Library/Receipts/com.apple.pkg.XcodeSystemResources.plist
sudo rm -f /private/var/db/receipts/com.apple.pkg.Xcode.bom

echo "Сбрасываем путь к Command Line Tools..."
sudo xcode-select --reset 2> /dev/null

echo "✅ Полное удаление Xcode и сопутствующих данных завершено."