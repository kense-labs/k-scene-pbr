namespace scene_pbr;

import std;
import .internal.scene_pbr_core;

struct PbrInput {
    albedo:    i64 = 800,
    metallic:  i64 = 0,
    roughness: i64 = 500,
    ndotl:     i64 = 1000,
    ndotv:     i64 = 1000,
}

struct PbrShade {
    ok:          bool = false,
    rc:          i64  = 0,
    diffuse:     i64  = 0,
    specular_f0: i64  = 0,
    total_out:   i64  = 0,
}

inline fn pbr_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "pbr_material_out_of_range"; }
    if rc == 2 { return "invalid_dot_product"; }
    return "unknown_error";
}

inline fn shade_surface(req: PbrInput&) -> PbrShade {
    if req.albedo < 0 || req.albedo > 1000 || req.metallic < 0 || req.metallic > 1000 || req.roughness < 0 || req.roughness > 1000 {
        return PbrShade { ok: false, rc: 1, .. };
    }
    if req.ndotl < 0 || req.ndotl > 1000 || req.ndotv < 0 || req.ndotv > 1000 {
        return PbrShade { ok: false, rc: 2, .. };
    }
    let f0 = 40 + ((req.albedo - 40) * req.metallic) / 1000;
    let fres = scene_pbr_core::fresnel_schlick_milli(f0, req.ndotv);
    let diffuse = ((1000 - req.metallic) * req.albedo * req.ndotl) / 1000000;
    let spec = (fres * (1000 - req.roughness / 2) * req.ndotl) / 1000000;
    return PbrShade { ok: true, rc: 0, diffuse: diffuse, specular_f0: f0, total_out: diffuse + spec };
}
