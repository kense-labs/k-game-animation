namespace game_animation_core;

import std;

inline fn allowed_targets(cur: i64) -> i64 {
    if cur == 0 { return 6; }
    if cur == 1 { return 5; }
    return if cur == 2 { 3 } else { 0 };
}
