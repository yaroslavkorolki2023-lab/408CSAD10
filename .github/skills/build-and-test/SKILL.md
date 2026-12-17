---
name: build-and-test
description: Налаштування складання (Cargo, cargo test), тест BasicAddition.
---

# Коли застосовувати
Після project-scaffold, коли немає системи складання або тестів.

# Вхідні дані
Каркас проєкту від `project-scaffold`.

# Результат
- `Cargo.toml`: `[package] name = "hello"`, `edition = "2021"`; окремих залежностей немає.
- `src/lib.rs`: `pub fn add(a: i64, b: i64) -> i64`, документаційний коментар з прикладом.
- `src/main.rs`: `fn main() { println!("Hello, World!"); }`.
- `tests/basic.rs`: інтеграційний тест `#[test] #[allow(non_snake_case)] fn BasicAddition()` (`assert_eq!(hello::add(2, 3), 5)`) та тест для від'ємних чисел.
- `ci.sh` (`set -euo pipefail`) і `ci.ps1` (`$ErrorActionPreference = "Stop"`, перевірка `$LASTEXITCODE`):
  `cargo build --release` → `cargo test --release` → запуск `target/release/hello`.
- Скрипт перевірки `scripts/check.sh` (Windows: `scripts/check.ps1`): нічого не змінює; FAIL, якщо бракує файлів проєкту/агента, рядків `target/`, `**/*.rs.bk` у `.gitignore`, однієї з трьох ОС у `ci.yml` або якщо `ci.yml` містить власні команди складання; друкує PASS/FAIL на кожен пункт.

# Перевірка
1. `ci.sh` (Windows: `ci.ps1`) завершується з кодом 0
2. є виконуваний файл: target/release/hello (Windows: target\release\hello.exe)
3. тест `tests/basic.rs::BasicAddition` – passed
4. `target/` ігнорується Git

# Приклад
Після каркаса → успішне складання і звіт тестів з BasicAddition passed.

# Типова помилка
Тест не знайдено (0 tests) – виправити назву/шлях тесту, тести не вимикати.
