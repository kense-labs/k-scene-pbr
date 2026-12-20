import std;
import scene_pbr from "..";

fn main() {
    var m = scene_pbr::PbrInput { albedo: 800, metallic: 1000, roughness: 200, ndotl: 1000, ndotv: 1000 };
    let r = scene_pbr::shade_surface(m);
    assert(r.ok && r.diffuse == 0 && r.specular_f0 == 800 && r.total_out > 0);

    var bad = scene_pbr::PbrInput { albedo: 800, metallic: 1200, roughness: 200, ndotl: 1000, ndotv: 1000 };
    let e = scene_pbr::shade_surface(bad);
    assert(!e.ok && e.rc == 1);
    assert(scene_pbr::pbr_diagnostic(e.rc) == "pbr_material_out_of_range");
    assert(scene_pbr::pbr_diagnostic(0) == "ok");
    assert(scene_pbr::pbr_diagnostic(1) == "pbr_material_out_of_range");
    assert(scene_pbr::pbr_diagnostic(2) == "invalid_dot_product");
    assert(scene_pbr::pbr_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_pbr::PbrInput { albedo: 800, metallic: 1000, roughness: 200, ndotl: -1, ndotv: 1000 };
    let cov_r_1 = scene_pbr::shade_surface(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
