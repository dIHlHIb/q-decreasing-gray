import Profiles
namespace Gray

def Extra06Rows : List Nat := [2241, 2250, 2251]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra06 : Extra06Rows.all samples = true := by decide +kernel

end Gray
