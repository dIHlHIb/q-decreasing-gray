import Profiles
namespace Gray

def Extra03Rows : List Nat := [2231, 2238, 2240]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra03 : Extra03Rows.all samples = true := by decide +kernel

end Gray
