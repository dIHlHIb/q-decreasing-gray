import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks18 : clockCover 18 [0, 1, 18, 35, 52, 69, 86, 103, 120] = true := by decide +kernel

end Gray
