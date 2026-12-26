import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks08 : clockCover 8 [0, 1, 8, 15, 22, 29, 36, 43, 50] = true := by decide +kernel

end Gray
