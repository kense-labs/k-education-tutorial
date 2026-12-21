namespace education_tutorial_core;

import std;

inline fn valid_bounds(cur: i64, total: i64) -> bool {
    return total > 0 && cur >= 1 && cur <= total;
}
