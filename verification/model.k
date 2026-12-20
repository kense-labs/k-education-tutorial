import std;
import education_tutorial from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let curs:  const i64[4]  = [0, 1, 3, 4];
    let passs: const bool[4] = [false, true, false, true];
    for ci in 0..4 {
        for pi in 0..4 {
            let exp = curs[ci] >= 1 && curs[ci] <= 3 && passs[pi];
            let r = education_tutorial::next_lesson(curs[ci], 3, passs[pi]);
            let wdone = curs[ci] == 3;
            let wn = if wdone { 3 } else { curs[ci] + 1 };
            let post = if exp { r.rc == 0 && r.completed == wdone && r.next_idx == wn } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
