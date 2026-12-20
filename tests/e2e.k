import std;
import game_animation from "..";

fn main() {
    var m = game_animation::AnimMachine { state: 0, blend_ms: 0, transitions: 0 };
    let r = game_animation::change_state(m, 1, 150);
    assert(r.ok && r.state == 1 && r.blend_ms == 150 && m.transitions == 1);

    let e = game_animation::change_state(m, 1, 100);
    assert(!e.ok && e.rc == 3 && m.transitions == 1);
    assert(game_animation::animation_diagnostic(e.rc) == "disallowed_state_transition");
    assert(game_animation::animation_diagnostic(0) == "ok");
    assert(game_animation::animation_diagnostic(1) == "invalid_animation_state");
    assert(game_animation::animation_diagnostic(2) == "negative_blend_duration");
    assert(game_animation::animation_diagnostic(3) == "disallowed_state_transition");
    assert(game_animation::animation_diagnostic(99) == "unknown_error");
    var cov_sp_1 = game_animation::AnimMachine { state: 0, blend_ms: 0, transitions: 0 };
    let cov_r_1 = game_animation::change_state(cov_sp_1, -1, 150);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_sp_2 = game_animation::AnimMachine { state: 0, blend_ms: 0, transitions: 0 };
    let cov_r_2 = game_animation::change_state(cov_sp_2, 1, -1);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    var cov_m2 = game_animation::AnimMachine { state: 2, blend_ms: 0, transitions: 0 };
    let cov_r2 = game_animation::change_state(cov_m2, 0, 50);
    assert(cov_r2.ok && cov_r2.state == 0);
    print("E2E OK");
}
