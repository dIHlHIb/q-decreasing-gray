import Many
namespace Gray

set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
theorem S06r059 : (List.range' 59 2).all (row many 8 6 [0, 1, 6, 11, 16, 21, 26, 31, 36]) = true := by decide +kernel

end Gray
