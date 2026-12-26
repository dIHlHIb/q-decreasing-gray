import Two
namespace Gray

set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
theorem S04r035 : (List.range' 35 3).all (row two 16 4 [0, 1, 4, 7, 10, 13, 16, 19, 22]) = true := by decide +kernel

end Gray
