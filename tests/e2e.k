import std;
import transfer_nfs from "..";

fn main() {
    // 01: rsize clamped read & tail EOF read
    let r1 = transfer_nfs::read_range(7, 3, 3, 100, 0, 80, 64);
    assert(r1.ok && r1.read_bytes == 64 && !r1.eof);
    let r2 = transfer_nfs::read_range(7, 3, 3, 100, 64, 64, 64);
    assert(r2.ok && r2.read_bytes == 36 && r2.eof);

    // 02: diagnostics for stale handle, offset past EOF, bad count
    let e1 = transfer_nfs::read_range(7, 2, 3, 100, 0, 32, 64);
    assert(!e1.ok && e1.rc == 2 && transfer_nfs::nfs_diagnostic(e1.rc) == "nfs4err_stale_filehandle");
    let e2 = transfer_nfs::read_range(7, 3, 3, 100, 101, 32, 64);
    assert(!e2.ok && e2.rc == 3 && transfer_nfs::nfs_diagnostic(e2.rc) == "offset_past_eof");
    let e3 = transfer_nfs::read_range(0, 3, 3, 100, 0, 32, 64);
    assert(!e3.ok && e3.rc == 1 && transfer_nfs::nfs_diagnostic(e3.rc) == "invalid_nfs_handle_or_params");

    // 03: zero-byte file read succeeds with eof
    let r0 = transfer_nfs::read_range(7, 3, 3, 0, 0, 16, 64);
    assert(r0.ok && r0.read_bytes == 0 && r0.eof);
    print("E2E OK");
}
