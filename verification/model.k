import std;
import math;
import science_special from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xs = [-1.0, 0.0, 1.0, 4.0, 12.0];
    for kind in 0..4 {
        for xi in 0..5 {
            let x = xs[xi];
            let res = science_special::special_value(kind, x);
            let exp = (kind == 0) || (kind == 1 && x > 0.0) || (kind == 2 && abs(x) <= 10.0);
            var post = !exp && res.rc > 0;
            if exp {
                post = res.rc == 0 && is_finite(res.value);
                if kind == 0 { post = post && abs(res.value) <= 1.0001; }
                if kind == 1 && x == 4.0 { post = post && abs(res.value - log(6.0)) < 1.0e-9; }
                if kind == 2 && x == 0.0 { post = post && abs(res.value - 1.0) < 1.0e-12; }
            }
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
