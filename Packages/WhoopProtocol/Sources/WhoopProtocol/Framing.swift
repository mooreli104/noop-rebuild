public func crc8(_ bytes: [UInt8]) -> UInt8{
    let divisor: UInt8 = 0x07
    var remainder: UInt8 = 0x00

    for byte in bytes{
        remainder ^= byte
        for _ in 0..<8{
            if remainder & 0x80 != 0{
                remainder = (remainder << 1) ^ divisor
            }
            else{
                remainder <<= 1
            }
        }
    }
    return remainder
}

public func crc32(_ bytes: [UInt8]) -> UInt32{
    let divisor: UInt32 = 0xEDB88320
    var remainder: UInt32 = 0xFFFFFFFF
    for byte in bytes{
        remainder ^= UInt32(byte)
        for _ in 0..<8{
            if remainder & 0x01 != 0{
                remainder = (remainder >> 1) ^ divisor;
            }
            else{
                remainder >>= 1
            }
        }
    }
    return (remainder ^ 0xFFFFFFFF)
}

