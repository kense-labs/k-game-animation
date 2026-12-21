namespace game_animation;

import std;
import .internal.game_animation_core;

struct AnimMachine {
    state:       i64 = 0,
    blend_ms:    i64 = 0,
    transitions: i64 = 0,
}

struct AnimResult {
    ok:       bool = false,
    rc:       i64  = 0,
    state:    i64  = 0,
    blend_ms: i64  = 0,
}

inline fn animation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_animation_state"; }
    if rc == 2 { return "negative_blend_duration"; }
    if rc == 3 { return "disallowed_state_transition"; }
    return "unknown_error";
}

inline fn change_state(m: AnimMachine&, target: i64, blend_ms: i64) -> AnimResult {
    if target < 0 || target > 2 || m.state < 0 || m.state > 2 {
        return AnimResult { ok: false, rc: 1, .. };
    }
    if blend_ms < 0 || blend_ms > 5000 {
        return AnimResult { ok: false, rc: 2, .. };
    }
    let allowed = game_animation_core::allowed_targets(m.state);
    if ((allowed >> target) & 1) == 0 {
        return AnimResult { ok: false, rc: 3, .. };
    }
    m.state = target;
    m.blend_ms = blend_ms;
    m.transitions += 1;
    return AnimResult { ok: true, rc: 0, state: m.state, blend_ms: m.blend_ms };
}
