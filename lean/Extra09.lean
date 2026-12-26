import Profiles
namespace Gray

def Extra09Rows : List Nat := [2252, 2253, 2258]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra09 : Extra09Rows.all samples = true := by decide +kernel

end Gray
