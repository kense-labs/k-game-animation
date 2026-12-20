import std;
import game_animation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tgt in 0..4 {
        for bm in 0..2 {
            let bms: i64 = if bm == 1 { 100 } else { -10 };
            var m = game_animation::AnimMachine { state: 0, blend_ms: 0, transitions: 0 };
            let res = game_animation::change_state(m, tgt, bms);
            let exp = (tgt == 1 || tgt == 2) && (bms >= 0);
            let post = if exp {
                res.rc == 0 && res.state == tgt && m.transitions == 1
            } else {
                res.rc > 0 && m.state == 0 && m.transitions == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
