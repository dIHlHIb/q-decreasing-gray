import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks17 : clockCover 17 [0, 1, 17, 33, 49, 65, 81, 97, 113] = true := by decide +kernel

end Gray
