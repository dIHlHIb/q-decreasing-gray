import Many
namespace Gray

set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
theorem S10r089 : (List.range' 89 3).all (row many 8 10 [0, 1, 10, 19, 28, 37, 46, 55, 64]) = true := by decide +kernel

end Gray
