import std;
import transfer_torrent from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let plens = [8192, 16384, 24576, 32768];
    let totals = [16384, 32769];
    let pbytes = [20, 40, 60, 80];
    for pi in 4 {
        for ti in 2 {
            for bi in 4 {
                let r = transfer_torrent::parse_metadata("f.bin", totals[ti], plens[pi], pbytes[bi]);
                let valid_pl = pi == 1 || pi == 3;
                let need_p = if valid_pl { (totals[ti] + plens[pi] - 1) / plens[pi] } else { -1 };
                let exp = valid_pl && pbytes[bi] == need_p * 20;
                let post = if exp {
                    r.rc == 0 && r.piece_count == need_p && r.last_piece_len > 0 && r.last_piece_len <= plens[pi]
                } else {
                    r.rc != 0 && r.piece_count == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
