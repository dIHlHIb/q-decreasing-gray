import Many
namespace Gray

set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
theorem S09r056 : (List.range' 56 3).all (row many 8 9 [0, 1, 9, 17, 25, 33, 41, 49, 57]) = true := by decide +kernel

end Gray
