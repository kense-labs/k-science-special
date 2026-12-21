namespace science_special;

import std;
import math;
import .internal.science_special_core;

struct SpecialResult {
    ok:    bool = false,
    rc:    i64  = 0,
    value: f64  = 0.0,
}

inline fn special_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown special function kind"; }
    return "argument outside function domain";
}

// kind: 0=erf(x), 1=lgamma(x) for x>0, 2=J0(x) for |x|<=10
inline fn special_value(kind: i64, x: f64) -> SpecialResult {
    if kind < 0 || kind > 2 {
        return SpecialResult { ok: false, rc: 1, .. };
    }
    if !is_finite(x) {
        return SpecialResult { ok: false, rc: 2, .. };
    }
    if kind == 0 {
        return SpecialResult { ok: true, rc: 0, value: science_special_core::erf_approx(x) };
    }
    if kind == 1 {
        if x <= 0.0 {
            return SpecialResult { ok: false, rc: 2, .. };
        }
        return SpecialResult { ok: true, rc: 0, value: science_special_core::lgamma_approx(x) };
    }
    if abs(x) > 10.0 {
        return SpecialResult { ok: false, rc: 2, .. };
    }
    return SpecialResult { ok: true, rc: 0, value: science_special_core::bessel_j0(x) };
}
