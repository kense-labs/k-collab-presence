namespace collab_presence_core;

import std;

fn valid_presence_code(code: i64) -> bool {
    return code >= 0 && code <= 3;
}
