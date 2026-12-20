namespace iot_zigbee_core;

import std;

fn le_u16(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) + (b[off + 1] as i64) * 256;
}
