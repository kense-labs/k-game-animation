namespace game_animation_core;

import std;

fn allowed_targets(cur: i64) -> i64 {
    if cur == 0 { return 6; }
    if cur == 1 { return 5; }
    if cur == 2 { return 3; }
    return 0;
}
