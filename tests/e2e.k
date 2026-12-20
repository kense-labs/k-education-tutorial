import std;
import education_tutorial from "..";

fn main() {
    let r1 = education_tutorial::next_lesson(1, 3, true);
    assert(r1.ok && r1.next_idx == 2 && !r1.completed);
    let r3 = education_tutorial::next_lesson(3, 3, true);
    assert(r3.ok && r3.completed);

    let blk = education_tutorial::next_lesson(1, 3, false);
    assert(!blk.ok && blk.rc == 2);
    assert(education_tutorial::tutorial_diagnostic(blk.rc) == "current_lesson_not_passed");

    let e1 = education_tutorial::next_lesson(0, 3, true);
    assert(!e1.ok && e1.rc == 1);
    assert(education_tutorial::tutorial_diagnostic(0) == "ok");
    assert(education_tutorial::tutorial_diagnostic(1) == "invalid_lesson_index");
    print("E2E OK");
}
