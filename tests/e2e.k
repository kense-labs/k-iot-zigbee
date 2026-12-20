import std;
import iot_zigbee from "..";

fn main() {
    // S16 -100 = 0xFF9C -> LE [0x9C=156, 0xFF=255]
    let f: const u8[5] = [0, 0, 41, 156, 255];
    let r = iot_zigbee::parse_attribute(f[..]);
    assert(r.ok && r.dtype == 41 && r.value == -100);

    let bad: const u8[5] = [0, 0, 99, 1, 2];
    let rb = iot_zigbee::parse_attribute(bad[..]);
    assert(!rb.ok && rb.rc == 2);
    assert(iot_zigbee::zigbee_diagnostic(rb.rc) == "unsupported_zcl_data_type");

    let short_z: const u8[2] = [0, 0];
    let b1 = iot_zigbee::parse_attribute(short_z[..]);
    assert(!b1.ok && b1.rc == 1);
    let fb: const u8[4] = [1, 0, 16, 1];
    let rb_bool = iot_zigbee::parse_attribute(fb[..]);
    assert(rb_bool.ok && rb_bool.value == 1);
    let fu8: const u8[4] = [2, 0, 32, 42];
    let ru8 = iot_zigbee::parse_attribute(fu8[..]);
    assert(ru8.ok && ru8.value == 42);
    let fu16_short: const u8[4] = [3, 0, 33, 1];
    let ru16_bad = iot_zigbee::parse_attribute(fu16_short[..]);
    assert(!ru16_bad.ok && ru16_bad.rc == 1);
    let fu16: const u8[5] = [3, 0, 33, 44, 1];
    let ru16 = iot_zigbee::parse_attribute(fu16[..]);
    assert(ru16.ok && ru16.value == 300);
    assert(iot_zigbee::zigbee_diagnostic(0) == "ok");
    assert(iot_zigbee::zigbee_diagnostic(1) == "truncated_zcl_attribute_frame");
    print("E2E OK");
}
