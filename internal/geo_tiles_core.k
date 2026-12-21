namespace geo_tiles_core;

import std;

inline fn pow2(z: i64) -> i64 {
    var n: i64 = 1;
    for i in 0..z { n = n * 2; }
    return n;
}

inline fn quadkey_digit(x: i64, y: i64, mask: i64) -> u8 {
    var d: i64 = 0;
    if (x & mask) != 0 { d += 1; }
    if (y & mask) != 0 { d += 2; }
    return (48 + d) as u8;
}
