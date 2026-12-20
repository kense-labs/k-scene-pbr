import std;
import scene_pbr from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mets: i64[3] = [0, 1000, 1200];
    for mi in 0..3 {
        for nl in 0..2 {
            let met = mets[mi];
            let ndotl: i64 = if nl == 1 { 1000 } else { -1 };
            var p = scene_pbr::PbrInput { albedo: 800, metallic: met, roughness: 400, ndotl: ndotl, ndotv: 1000 };
            let res = scene_pbr::shade_surface(p);
            let exp = (met <= 1000) && (ndotl >= 0);
            let exp_diff = if met == 1000 { 0 } else { 800 };
            let post = if exp {
                res.rc == 0 && res.diffuse == exp_diff && res.total_out >= res.diffuse
            } else {
                res.rc > 0 && res.total_out == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
