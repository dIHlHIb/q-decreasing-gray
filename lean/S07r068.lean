import Many
namespace Gray

set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
theorem S07r068 : (List.range' 68 2).all (row many 8 7 [0, 1, 7, 13, 19, 25, 31, 37, 43]) = true := by decide +kernel

end Gray
