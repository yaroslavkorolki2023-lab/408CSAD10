---
name: create-build
description: "Складання й тести через build-and-test."
disable-model-invocation: true
---
# /create-build

**Передумови:** успішно виконана попередня команда сценарію.

**Дії:**
1. Застосувати skill `build-and-test`.
2. Запустити `ci.sh` (Windows: `ci.ps1`).

**Очікувані файли:** `src/lib.rs`, `tests/basic.rs`, `ci.sh`, `ci.ps1`.

**Перевірка:** скрипт збірки – код 0, BasicAddition passed.

**Помилка:** показати вивід компілятора/тестів і зупинитися.

Повторний запуск безпечний: наявні файли не руйнуються, конфігурація не дублюється.
