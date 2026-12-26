import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks15 : clockCover 15 [0, 1, 15, 29, 43, 57, 71, 85, 99] = true := by decide +kernel

end Gray
