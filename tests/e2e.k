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
    print("E2E OK");
}
