import std;
import math;
import science_special from "..";

fn main() {
    let e0 = science_special::special_value(0, 0.0);
    assert(e0.ok && abs(e0.value) < 1.0e-7);
    let lg5 = science_special::special_value(1, 5.0); // ln(4!)=ln(24)
    assert(lg5.ok && abs(lg5.value - log(24.0)) < 1.0e-10);
    let j0 = science_special::special_value(2, 0.0);
    assert(j0.ok && abs(j0.value - 1.0) < 1.0e-12);

    let bad = science_special::special_value(1, 0.0);
    assert(!bad.ok && bad.rc == 2);
    assert(science_special::special_diagnostic(bad.rc) == "argument outside function domain");
    print("E2E OK");
}
