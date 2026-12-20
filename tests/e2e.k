import std;
import collab_presence from "..";

fn main() {
    var p = collab_presence::Presence { status: 0, updated_at: 10 };
    let r = collab_presence::set_presence(p, 1, 20);
    assert(r.ok && r.status == 1 && p.updated_at == 20);

    let stale = collab_presence::set_presence(p, 0, 20);
    assert(!stale.ok && stale.rc == 2 && p.status == 1);
    assert(collab_presence::presence_diagnostic(stale.rc) == "stale_presence_timestamp");
    print("E2E OK");
}
