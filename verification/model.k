import std;
import iot_zigbee from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dts:     const u8[4] = [16, 32, 33, 41];
    let bad_dts: const u8[4] = [0, 15, 50, 99];
    for i in 0..4 {
        let f: const u8[5] = [1, 0, dts[i], 250, 255];
        let r = iot_zigbee::parse_attribute(f[..]);
        let post = r.rc == 0 && r.attr_id == 1 && (dts[i] != 41 || r.value == -6);
        law(idx, true, r.ok, post);
        idx += 1;
    }
    for i in 0..4 {
        let f: const u8[5] = [1, 0, bad_dts[i], 1, 0];
        let r = iot_zigbee::parse_attribute(f[..]);
        law(idx, false, r.ok, r.rc == 2);
        idx += 1;
    }
    for i in 0..4 {
        let short_f: const u8[4] = [1, 0, dts[i], 5];
        let exp = dts[i] == 16 || dts[i] == 32;
        let r = iot_zigbee::parse_attribute(short_f[..]);
        let post = if exp { r.rc == 0 } else { r.rc == 1 };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
    for i in 0..4 {
        let tiny: const u8[3] = [1, 0, dts[i]];
        let r = iot_zigbee::parse_attribute(tiny[..]);
        law(idx, false, r.ok, r.rc == 1);
        idx += 1;
    }
}
