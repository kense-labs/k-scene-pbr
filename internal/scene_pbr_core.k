namespace scene_pbr_core;

import std;

inline fn fresnel_schlick_milli(f0: i64, ndotv: i64) -> i64 {
    let one_m = 1000 - ndotv;
    let p2 = (one_m * one_m) / 1000;
    let p5 = (p2 * p2 * one_m) / 1000000;
    return f0 + ((1000 - f0) * p5) / 1000;
}
