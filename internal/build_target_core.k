namespace build_target_core;

import std;

inline fn classify_arch(s: const u8[:]) -> i64 {
    if s == "x86_64" { return 1; }
    if s == "aarch64" { return 2; }
    if s == "wasm32" { return 3; }
    return 0;
}

inline fn classify_os(s: const u8[:]) -> i64 {
    if s == "linux" { return 1; }
    if s == "darwin" { return 2; }
    if s == "windows" { return 3; }
    if s == "wasi" { return 4; }
    return 0;
}
