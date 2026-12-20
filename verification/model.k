import std;
import build_target from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ai in 0..4 {
        for oi in 0..4 {
            let a = if ai == 0 { "x86_64" } else if ai == 1 { "aarch64" } else if ai == 2 { "wasm32" } else { "mips" };
            let o = if oi == 0 { "linux" } else if oi == 1 { "darwin" } else if oi == 2 { "wasi" } else { "dos" };
            var buf: u8[>..] = [];
            buf.append(a); buf.append("-unknown-"); buf.append(o);
            let exp = ai < 3 && oi < 3;
            let r = build_target::parse_target(buf[..]);
            let want_bits = if ai == 2 { 32 } else { 64 };
            let post = if exp {
                r.rc == 0 && r.arch_id == ai + 1 && r.ptr_bits == want_bits
            } else {
                r.rc == 2 && r.ptr_bits == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
