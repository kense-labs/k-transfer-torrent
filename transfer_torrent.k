namespace transfer_torrent;
import std;
import .internal.transfer_torrent_core;

struct TorrentMeta {
    ok:             bool = false,
    rc:             i64  = 0,
    piece_count:    i64  = 0,
    last_piece_len: i64  = 0,
}

inline fn torrent_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_torrent_name_or_length"; }
    if rc == 2 { return "invalid_piece_length"; }
    if rc == 3 { return "pieces_digest_length_mismatch"; }
    return "unknown_torrent_error";
}

inline fn parse_metadata(
    name:         const u8[:],
    total_len:    i64,
    piece_len:    i64,
    pieces_bytes: i64,
) -> TorrentMeta {
    if name.len == 0 || total_len <= 0 {
        return TorrentMeta { ok: false, rc: 1, .. };
    }
    if piece_len < 16384 || piece_len > 67108864 || !transfer_torrent_core::is_pow2(piece_len) {
        return TorrentMeta { ok: false, rc: 2, .. };
    }
    let expected_pieces = transfer_torrent_core::ceil_div(total_len, piece_len);
    if pieces_bytes != expected_pieces * 20 {
        return TorrentMeta { ok: false, rc: 3, .. };
    }
    let rem = total_len % piece_len;
    let last_len = if rem == 0 { piece_len } else { rem };
    return TorrentMeta { ok: true, rc: 0, piece_count: expected_pieces, last_piece_len: last_len };
}
