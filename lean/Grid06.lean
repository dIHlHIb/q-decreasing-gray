import Slice
import S06r000
import S06r008
import S06r011
import S06r014
import S06r017
import S06r020
import S06r023
import S06r026
import S06r029
import S06r032
import S06r035
import S06r038
import S06r041
import S06r044
import S06r047
import S06r050
import S06r053
import S06r056
import S06r059
namespace Gray

set_option maxHeartbeats 3000000
theorem Grid06 : Grid 6 [0, 1, 6, 11, 16, 21, 26, 31, 36] (fun top t => passes many 8 top t = true) := by
  apply rows
  intro s hs
  change s ≤ 60 at hs
  by_cases h0 : s < 8
  · exact slice _ 0 8 S06r000 s (by omega) h0
  by_cases h8 : s < 11
  · exact slice _ 8 3 S06r008 s (by omega) h8
  by_cases h11 : s < 14
  · exact slice _ 11 3 S06r011 s (by omega) h11
  by_cases h14 : s < 17
  · exact slice _ 14 3 S06r014 s (by omega) h14
  by_cases h17 : s < 20
  · exact slice _ 17 3 S06r017 s (by omega) h17
  by_cases h20 : s < 23
  · exact slice _ 20 3 S06r020 s (by omega) h20
  by_cases h23 : s < 26
  · exact slice _ 23 3 S06r023 s (by omega) h23
  by_cases h26 : s < 29
  · exact slice _ 26 3 S06r026 s (by omega) h26
  by_cases h29 : s < 32
  · exact slice _ 29 3 S06r029 s (by omega) h29
  by_cases h32 : s < 35
  · exact slice _ 32 3 S06r032 s (by omega) h32
  by_cases h35 : s < 38
  · exact slice _ 35 3 S06r035 s (by omega) h35
  by_cases h38 : s < 41
  · exact slice _ 38 3 S06r038 s (by omega) h38
  by_cases h41 : s < 44
  · exact slice _ 41 3 S06r041 s (by omega) h41
  by_cases h44 : s < 47
  · exact slice _ 44 3 S06r044 s (by omega) h44
  by_cases h47 : s < 50
  · exact slice _ 47 3 S06r047 s (by omega) h47
  by_cases h50 : s < 53
  · exact slice _ 50 3 S06r050 s (by omega) h50
  by_cases h53 : s < 56
  · exact slice _ 53 3 S06r053 s (by omega) h53
  by_cases h56 : s < 59
  · exact slice _ 56 3 S06r056 s (by omega) h56
  by_cases h59 : s < 61
  · exact slice _ 59 2 S06r059 s (by omega) h59
  omega

end Gray
