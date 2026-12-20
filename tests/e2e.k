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
    print("E2E OK");
}
