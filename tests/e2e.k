import std;
import geo_tiles from "..";

fn main() {
    let t = geo_tiles::tile_at(0, 0, 2);
    assert(t.ok && t.z == 2 && t.x == 2 && t.y == 2 && t.quadkey[..].len == 2);

    let bad = geo_tiles::tile_at(890000, 0, 2);
    assert(!bad.ok && bad.rc == 2);
    assert(geo_tiles::tiles_diagnostic(bad.rc) == "coordinate_outside_web_mercator");

    let z0 = geo_tiles::tile_at(-450000, -1800000, 0);
    assert(z0.ok && z0.x == 0 && z0.y == 0 && z0.quadkey[..].len == 0);

    let b1 = geo_tiles::tile_at(0, 0, 21);
    assert(!b1.ok && b1.rc == 1);
    assert(geo_tiles::tiles_diagnostic(0) == "ok");
    assert(geo_tiles::tiles_diagnostic(1) == "zoom_out_of_range");
    print("E2E OK");
}
