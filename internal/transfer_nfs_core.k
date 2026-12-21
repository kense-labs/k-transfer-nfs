namespace transfer_nfs_core;
import std;

inline fn clamp_read(rem: i64, req: i64, rsize: i64) -> i64 {
    var n = if req > rsize { rsize } else { req };
    if n > rem { n = rem; }
    return n;
}
