namespace geo_tiles;

import std;
import .internal.geo_tiles_core;

struct TileCoord {
    ok:      bool     = false,
    rc:      i64      = 0,
    z:       i64      = 0,
    x:       i64      = 0,
    y:       i64      = 0,
    quadkey: u8[..24] = "",
}

inline fn tiles_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "zoom_out_of_range"; }
    return "coordinate_outside_web_mercator";
}

inline fn tile_at(lat_e4: i64, lon_e4: i64, zoom: i64) -> TileCoord {
    if zoom < 0 || zoom > 20 {
        return TileCoord { ok: false, rc: 1, .. };
    }
    if lon_e4 < -1800000 || lon_e4 > 1800000 || lat_e4 < -850511 || lat_e4 > 850511 {
        return TileCoord { ok: false, rc: 2, .. };
    }
    let n = geo_tiles_core::pow2(zoom);
    var tx = ((lon_e4 + 1800000) * n) / 3600000;
    if tx >= n { tx = n - 1; }
    if tx < 0 { tx = 0; }
    var ty = ((850511 - lat_e4) * n) / 1701022;
    if ty >= n { ty = n - 1; }
    if ty < 0 { ty = 0; }
    var qk: u8[..24] = "";
    var i = zoom;
    while i > 0 {
        let mask = geo_tiles_core::pow2(i - 1);
        qk.push(geo_tiles_core::quadkey_digit(tx, ty, mask));
        i -= 1;
    }
    return TileCoord { ok: true, rc: 0, z: zoom, x: tx, y: ty, quadkey: qk };
}
