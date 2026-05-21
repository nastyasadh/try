#!/bin/bash

echo "Запуск проверки web-проекта..."

if [ ! -f "index.html" ]; then
  echo "Ошибка: файл index.html не найден"
  exit 1
fi

if [ ! -f "style.css" ]; then
  echo "Ошибка: файл style.css не найден"
  exit 1
fi

if ! grep -q "Мое web-решение" index.html; then
  echo "Ошибка: в index.html отсутствует обязательный заголовок"
  exit 1
fi

if ! grep -q "style.css" index.html; then
  echo "Ошибка: файл style.css не подключен в index.html"
  exit 1
fi

echo "Все проверки успешно пройдены"
exit 0