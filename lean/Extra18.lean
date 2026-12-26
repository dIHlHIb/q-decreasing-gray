import Profiles
namespace Gray

def Extra18Rows : List Nat := [2272, 2273, 2274]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra18 : Extra18Rows.all samples = true := by decide +kernel

end Gray
