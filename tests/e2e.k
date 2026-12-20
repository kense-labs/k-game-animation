import std;
import game_animation from "..";

fn main() {
    var m = game_animation::AnimMachine { state: 0, blend_ms: 0, transitions: 0 };
    let r = game_animation::change_state(m, 1, 150);
    assert(r.ok && r.state == 1 && r.blend_ms == 150 && m.transitions == 1);

    let e = game_animation::change_state(m, 1, 100);
    assert(!e.ok && e.rc == 3 && m.transitions == 1);
    assert(game_animation::animation_diagnostic(e.rc) == "disallowed_state_transition");
    print("E2E OK");
}
