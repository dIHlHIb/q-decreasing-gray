import Profiles
namespace Gray

def Extra27Rows : List Nat := [2433, 2444, 2455]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra27 : Extra27Rows.all samples = true := by decide +kernel

end Gray
