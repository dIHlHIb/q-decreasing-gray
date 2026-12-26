import Slice
import S07r000
import S07r008
import S07r011
import S07r014
import S07r017
import S07r020
import S07r023
import S07r026
import S07r029
import S07r032
import S07r035
import S07r038
import S07r041
import S07r044
import S07r047
import S07r050
import S07r053
import S07r056
import S07r059
import S07r062
import S07r065
import S07r068
namespace Gray

set_option maxHeartbeats 3000000
theorem Grid07 : Grid 7 [0, 1, 7, 13, 19, 25, 31, 37, 43] (fun top t => passes many 8 top t = true) := by
  apply rows
  intro s hs
  change s ≤ 69 at hs
  by_cases h0 : s < 8
  · exact slice _ 0 8 S07r000 s (by omega) h0
  by_cases h8 : s < 11
  · exact slice _ 8 3 S07r008 s (by omega) h8
  by_cases h11 : s < 14
  · exact slice _ 11 3 S07r011 s (by omega) h11
  by_cases h14 : s < 17
  · exact slice _ 14 3 S07r014 s (by omega) h14
  by_cases h17 : s < 20
  · exact slice _ 17 3 S07r017 s (by omega) h17
  by_cases h20 : s < 23
  · exact slice _ 20 3 S07r020 s (by omega) h20
  by_cases h23 : s < 26
  · exact slice _ 23 3 S07r023 s (by omega) h23
  by_cases h26 : s < 29
  · exact slice _ 26 3 S07r026 s (by omega) h26
  by_cases h29 : s < 32
  · exact slice _ 29 3 S07r029 s (by omega) h29
  by_cases h32 : s < 35
  · exact slice _ 32 3 S07r032 s (by omega) h32
  by_cases h35 : s < 38
  · exact slice _ 35 3 S07r035 s (by omega) h35
  by_cases h38 : s < 41
  · exact slice _ 38 3 S07r038 s (by omega) h38
  by_cases h41 : s < 44
  · exact slice _ 41 3 S07r041 s (by omega) h41
  by_cases h44 : s < 47
  · exact slice _ 44 3 S07r044 s (by omega) h44
  by_cases h47 : s < 50
  · exact slice _ 47 3 S07r047 s (by omega) h47
  by_cases h50 : s < 53
  · exact slice _ 50 3 S07r050 s (by omega) h50
  by_cases h53 : s < 56
  · exact slice _ 53 3 S07r053 s (by omega) h53
  by_cases h56 : s < 59
  · exact slice _ 56 3 S07r056 s (by omega) h56
  by_cases h59 : s < 62
  · exact slice _ 59 3 S07r059 s (by omega) h59
  by_cases h62 : s < 65
  · exact slice _ 62 3 S07r062 s (by omega) h62
  by_cases h65 : s < 68
  · exact slice _ 65 3 S07r065 s (by omega) h65
  by_cases h68 : s < 70
  · exact slice _ 68 2 S07r068 s (by omega) h68
  omega

end Gray
