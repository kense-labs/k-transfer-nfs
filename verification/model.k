import std;
import transfer_nfs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let gens = [2, 3, 4];
    let offs = [0, 50, 100, 101];
    let cnts = [0, 32, 80];
    for gi in 3 {
        for oi in 4 {
            for ci in 3 {
                let r = transfer_nfs::read_range(1, gens[gi], 3, 100, offs[oi], cnts[ci], 64);
                let exp = gens[gi] == 3 && offs[oi] <= 100 && cnts[ci] > 0;
                let post = if exp {
                    r.rc == 0 && r.read_bytes <= 64 && offs[oi] + r.read_bytes <= 100 && r.eof == (offs[oi] + r.read_bytes == 100)
                } else {
                    r.rc != 0 && r.read_bytes == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
