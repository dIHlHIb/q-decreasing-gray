import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks12 : clockCover 12 [0, 1, 12, 23, 34, 45, 56, 67, 78] = true := by decide +kernel

end Gray
