#!/usr/bin/env bash
set -euo pipefail

cargo build --release
cargo test --release
"$(pwd)/target/release/hello"
