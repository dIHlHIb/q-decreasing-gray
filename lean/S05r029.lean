import Many
namespace Gray

set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
theorem S05r029 : (List.range' 29 3).all (row many 8 5 [0, 1, 5, 9, 13, 17, 21, 25, 29]) = true := by decide +kernel

end Gray
