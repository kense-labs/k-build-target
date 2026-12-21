namespace build_target;

import std;
import .internal.build_target_core;

struct TargetTriple {
    ok:       bool = false,
    rc:       i64  = 0,
    arch_id:  i64  = 0,
    os_id:    i64  = 0,
    ptr_bits: i64  = 0,
}

inline fn target_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "malformed_target_triple"; }
    if rc == 2 { return "unsupported_arch_or_os"; }
    return "unknown_error";
}

inline fn parse_target(triple: const u8[:]) -> TargetTriple {
    var d1: i64 = -1;
    var d2: i64 = -1;
    for i in 0..triple.len {
        if triple[i] == 45 {
            if d1 < 0 { d1 = i; }
            else if d2 < 0 { d2 = i; }
            else { return TargetTriple { ok: false, rc: 1, .. }; }
        }
    }
    if d1 <= 0 || d2 <= d1 + 1 || d2 >= triple.len - 1 {
        return TargetTriple { ok: false, rc: 1, .. };
    }
    let arch_id = build_target_core::classify_arch(triple[0..d1]);
    let os_id = build_target_core::classify_os(triple[(d2 + 1)..triple.len]);
    if arch_id == 0 || os_id == 0 {
        return TargetTriple { ok: false, rc: 2, .. };
    }
    let bits = if arch_id == 3 { 32 } else { 64 };
    return TargetTriple { ok: true, rc: 0, arch_id: arch_id, os_id: os_id, ptr_bits: bits };
}
