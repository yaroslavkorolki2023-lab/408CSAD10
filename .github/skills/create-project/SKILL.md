---
name: create-project
description: "Каркас проєкту через project-scaffold."
disable-model-invocation: true
---
# /create-project

**Передумови:** успішно виконана попередня команда сценарію.

**Дії:**
1. Застосувати skill `project-scaffold` (мова Rust, назва hello).

**Очікувані файли:** `Cargo.toml`, `src/main.rs`, `README.md`, `.gitignore`.

**Перевірка:** перевірки skill project-scaffold.

**Помилка:** назвати відсутній файл і зупинитися.

Повторний запуск безпечний: наявні файли не руйнуються, конфігурація не дублюється.
