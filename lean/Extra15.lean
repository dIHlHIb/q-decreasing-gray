import Profiles
namespace Gray

def Extra15Rows : List Nat := [2263, 2270, 2271]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra15 : Extra15Rows.all samples = true := by decide +kernel

end Gray
