namespace collab_presence;

import std;
import .internal.collab_presence_core;

struct Presence {
    status:     i64 = 0,
    updated_at: i64 = 0,
}

struct PresenceResult {
    ok:         bool = false,
    rc:         i64  = 0,
    status:     i64  = 0,
    updated_at: i64  = 0,
}

inline fn presence_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_presence_status"; }
    return "stale_presence_timestamp";
}

inline fn set_presence(p: Presence&, status: i64, ts: i64) -> PresenceResult {
    if !collab_presence_core::valid_presence_code(status) {
        return PresenceResult { ok: false, rc: 1, status: p.status, updated_at: p.updated_at };
    }
    if ts <= p.updated_at {
        return PresenceResult { ok: false, rc: 2, status: p.status, updated_at: p.updated_at };
    }
    p.status = status;
    p.updated_at = ts;
    return PresenceResult { ok: true, rc: 0, status: p.status, updated_at: p.updated_at };
}
