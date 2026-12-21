namespace transfer_torrent_core;
import std;

inline fn is_pow2(n: i64) -> bool {
    return n > 0 && (n & (n - 1)) == 0;
}

inline fn ceil_div(a: i64, b: i64) -> i64 {
    if a == 0 { return 0; }
    return (a + b - 1) / b;
}
