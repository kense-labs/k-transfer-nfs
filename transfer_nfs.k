namespace transfer_nfs;
import std;
import .internal.transfer_nfs_core;

struct NfsReadResult {
    ok:         bool = false,
    rc:         i64  = 0,
    read_bytes: i64  = 0,
    eof:        bool = false,
}

inline fn nfs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_nfs_handle_or_params"; }
    if rc == 2 { return "nfs4err_stale_filehandle"; }
    if rc == 3 { return "offset_past_eof"; }
    return "unknown_nfs_error";
}

inline fn read_range(
    fh_id:     i64,
    fh_gen:    i64,
    live_gen:  i64,
    file_size: i64,
    offset:    i64,
    count:     i64,
    rsize:     i64,
) -> NfsReadResult {
    if fh_id <= 0 || file_size < 0 || offset < 0 || count <= 0 || rsize < 1 {
        return NfsReadResult { ok: false, rc: 1, .. };
    }
    if fh_gen != live_gen {
        return NfsReadResult { ok: false, rc: 2, .. };
    }
    if offset > file_size {
        return NfsReadResult { ok: false, rc: 3, .. };
    }
    let got = transfer_nfs_core::clamp_read(file_size - offset, count, rsize);
    return NfsReadResult {
        ok:         true,
        rc:         0,
        read_bytes: got,
        eof:        offset + got == file_size,
    };
}
