import std;
import collab_presence from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sts: const i64[4] = [-1, 0, 2, 4];
    let tss: const i64[4] = [5, 10, 11, 20];
    for si in 0..4 {
        for ti in 0..4 {
            var p = collab_presence::Presence { status: 1, updated_at: 10 };
            let exp = sts[si] >= 0 && sts[si] <= 3 && tss[ti] > 10;
            let r = collab_presence::set_presence(p, sts[si], tss[ti]);
            let post = if exp { r.rc == 0 && p.status == sts[si] && p.updated_at == tss[ti] } else { r.rc > 0 && p.status == 1 && p.updated_at == 10 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
