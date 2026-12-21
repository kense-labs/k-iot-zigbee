namespace iot_zigbee;

import std;
import .internal.iot_zigbee_core;

struct ZclAttribute {
    ok:      bool = false,
    rc:      i64  = 0,
    attr_id: i64  = 0,
    dtype:   i64  = 0,
    value:   i64  = 0,
}

inline fn zigbee_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_zcl_attribute_frame"; }
    return "unsupported_zcl_data_type";
}

inline fn parse_attribute(buf: const u8[:]) -> ZclAttribute {
    // [0..2]=attr_id LE, [2]=dtype (16=bool, 32=u8, 33=u16, 41=s16), [3..]=val
    if buf.len < 4 {
        return ZclAttribute { ok: false, rc: 1, .. };
    }
    let aid = iot_zigbee_core::le_u16(buf, 0);
    let dtype = buf[2] as i64;
    if dtype == 16 {
        return ZclAttribute { ok: true, rc: 0, attr_id: aid, dtype: dtype, value: if buf[3] != 0 { 1 } else { 0 } };
    }
    if dtype == 32 {
        return ZclAttribute { ok: true, rc: 0, attr_id: aid, dtype: dtype, value: buf[3] as i64 };
    }
    if dtype == 33 {
        if buf.len < 5 { return ZclAttribute { ok: false, rc: 1, .. }; }
        return ZclAttribute { ok: true, rc: 0, attr_id: aid, dtype: dtype, value: iot_zigbee_core::le_u16(buf, 3) };
    }
    if dtype == 41 { // S16
        if buf.len < 5 { return ZclAttribute { ok: false, rc: 1, .. }; }
        var v = iot_zigbee_core::le_u16(buf, 3);
        if v >= 32768 { v = v - 65536; }
        return ZclAttribute { ok: true, rc: 0, attr_id: aid, dtype: dtype, value: v };
    }
    return ZclAttribute { ok: false, rc: 2, .. };
}
