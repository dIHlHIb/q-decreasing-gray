import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks09 : clockCover 9 [0, 1, 9, 17, 25, 33, 41, 49, 57] = true := by decide +kernel

end Gray
