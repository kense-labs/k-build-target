import std;
import build_target from "..";

fn main() {
    let t1 = build_target::parse_target("aarch64-apple-darwin");
    assert(t1.ok && t1.arch_id == 2 && t1.os_id == 2 && t1.ptr_bits == 64);
    let t2 = build_target::parse_target("wasm32-unknown-wasi");
    assert(t2.ok && t2.arch_id == 3 && t2.os_id == 4 && t2.ptr_bits == 32);

    let bad = build_target::parse_target("aarch64-apple-plan9");
    assert(!bad.ok && bad.rc == 2);
    assert(build_target::target_diagnostic(bad.rc) == "unsupported_arch_or_os");
    assert(build_target::target_diagnostic(99) == "unknown_error");
    let e1 = build_target::parse_target("badtriple");
    assert(!e1.ok && e1.rc == 1);
    let e2 = build_target::parse_target("riscv64-unknown-linux");
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
