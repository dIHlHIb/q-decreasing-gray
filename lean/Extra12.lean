import Profiles
namespace Gray

def Extra12Rows : List Nat := [2260, 2261, 2262]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra12 : Extra12Rows.all samples = true := by decide +kernel

end Gray
