namespace science_special_core;

import std;
import math;

inline fn erf_approx(x: f64) -> f64 {
    let sign = if x < 0.0 { -1.0 } else { 1.0 };
    let ax = abs(x);
    let t = 1.0 / (1.0 + 0.3275911 * ax);
    let y = 1.0 - (((((1.061405429 * t - 1.453152027) * t + 1.421413741) * t - 0.284496736) * t + 0.254829592) * t) * exp(-ax * ax);
    return sign * y;
}

inline fn lgamma_approx(z_in: f64) -> f64 {
    let p = [0.99999999999980993, 676.5203681218851, -1259.1392167224028, 771.32342877765313, -176.61502916214059, 12.507343278686905, -0.13857109526572012, 9.9843695780195716e-6, 1.5056327351493116e-7];
    let z = z_in - 1.0;
    var x = p[0];
    for i in 1..9 { x += p[i] / (z + (i * 1.0)); }
    let t = z + 7.5;
    return 0.5 * log(2.0 * 3.14159265358979323846) + (z + 0.5) * log(t) - t + log(x);
}

inline fn bessel_j0(x: f64) -> f64 {
    let xh2 = 0.25 * x * x;
    var term = 1.0;
    var sum = 1.0;
    for k in 1..18 {
        term = -term * xh2 / ((k * k) * 1.0);
        sum += term;
    }
    return sum;
}
