namespace education_tutorial;

import std;
import .internal.education_tutorial_core;

struct TutorialProgress {
    ok:        bool = false,
    rc:        i64  = 0,
    next_idx:  i64  = 0,
    completed: bool = false,
}

inline fn tutorial_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_lesson_index"; }
    return "current_lesson_not_passed";
}

inline fn next_lesson(current_idx: i64, total_lessons: i64, current_passed: bool) -> TutorialProgress {
    if !education_tutorial_core::valid_bounds(current_idx, total_lessons) {
        return TutorialProgress { ok: false, rc: 1, .. };
    }
    if !current_passed {
        return TutorialProgress { ok: false, rc: 2, next_idx: current_idx, completed: false };
    }
    if current_idx == total_lessons {
        return TutorialProgress { ok: true, rc: 0, next_idx: total_lessons, completed: true };
    }
    return TutorialProgress { ok: true, rc: 0, next_idx: current_idx + 1, completed: false };
}
