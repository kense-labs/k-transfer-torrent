import std;
import transfer_torrent from "..";

fn main() {
    // 01: valid 3-piece torrent (2 * 16384 + 1000 = 33768 bytes, 60 hash bytes)
    let r1 = transfer_torrent::parse_metadata("kense.iso", 33768, 16384, 60);
    assert(r1.ok && r1.piece_count == 3 && r1.last_piece_len == 1000);
    let r2 = transfer_torrent::parse_metadata("exact.bin", 32768, 16384, 40);
    assert(r2.ok && r2.piece_count == 2 && r2.last_piece_len == 16384);

    // 02: diagnostics for non-power-of-two piece length, hash count mismatch, empty name
    let e1 = transfer_torrent::parse_metadata("k.iso", 30000, 20000, 40);
    assert(!e1.ok && e1.rc == 2 && transfer_torrent::torrent_diagnostic(e1.rc) == "invalid_piece_length");
    let e2 = transfer_torrent::parse_metadata("k.iso", 33768, 16384, 80);
    assert(!e2.ok && e2.rc == 3 && transfer_torrent::torrent_diagnostic(e2.rc) == "pieces_digest_length_mismatch");
    let e3 = transfer_torrent::parse_metadata("", 16384, 16384, 20);
    assert(!e3.ok && e3.rc == 1 && transfer_torrent::torrent_diagnostic(e3.rc) == "invalid_torrent_name_or_length");

    // 03: single-piece boundary
    let r3 = transfer_torrent::parse_metadata("one.bin", 1, 16384, 20);
    assert(r3.ok && r3.piece_count == 1 && r3.last_piece_len == 1);
    // diagnostic coverage
    assert(transfer_torrent::torrent_diagnostic(0) == "ok");
    assert(transfer_torrent::torrent_diagnostic(1) == "invalid_torrent_name_or_length");
    assert(transfer_torrent::torrent_diagnostic(2) == "invalid_piece_length");
    assert(transfer_torrent::torrent_diagnostic(3) == "pieces_digest_length_mismatch");
    assert(transfer_torrent::torrent_diagnostic(99) == "unknown_torrent_error");
    assert(transfer_torrent::torrent_diagnostic(-1) == "unknown_torrent_error");
    print("E2E OK");
}
