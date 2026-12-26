import Profiles
namespace Gray

def Extra24Rows : List Nat := [2283, 2284, 2285]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra24 : Extra24Rows.all samples = true := by decide +kernel

end Gray
