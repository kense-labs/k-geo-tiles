import std;
import geo_tiles from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lats: const i64[4] = [-890000, -450000, 0, 850511];
    let lons: const i64[2] = [-1800000, 1790000];
    let zs:   const i64[4] = [-1, 0, 5, 21];
    for ai in 0..4 {
        for li in 0..2 {
            for zi in 0..4 {
                let lat = lats[ai];
                let lon = lons[li];
                let z = zs[zi];
                let exp = z >= 0 && z <= 20 && lon >= -1800000 && lon <= 1800000 && lat >= -850511 && lat <= 850511;
                let r = geo_tiles::tile_at(lat, lon, z);
                var n: i64 = 1;
                if exp { for k in 0..z { n = n * 2; } }
                let post = if exp {
                    r.rc == 0 && r.x >= 0 && r.x < n && r.y >= 0 && r.y < n && r.quadkey[..].len == z
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
