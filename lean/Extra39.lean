import Profiles
namespace Gray

def Extra39Rows : List Nat := [2660, 2661, 2672]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra39 : Extra39Rows.all samples = true := by decide +kernel

end Gray
