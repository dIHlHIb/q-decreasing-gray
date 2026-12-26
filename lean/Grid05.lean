import Slice
import S05r000
import S05r008
import S05r011
import S05r014
import S05r017
import S05r020
import S05r023
import S05r026
import S05r029
import S05r032
import S05r035
import S05r038
import S05r041
import S05r044
import S05r047
import S05r050
namespace Gray

set_option maxHeartbeats 3000000
theorem Grid05 : Grid 5 [0, 1, 5, 9, 13, 17, 21, 25, 29] (fun top t => passes many 8 top t = true) := by
  apply rows
  intro s hs
  change s ≤ 51 at hs
  by_cases h0 : s < 8
  · exact slice _ 0 8 S05r000 s (by omega) h0
  by_cases h8 : s < 11
  · exact slice _ 8 3 S05r008 s (by omega) h8
  by_cases h11 : s < 14
  · exact slice _ 11 3 S05r011 s (by omega) h11
  by_cases h14 : s < 17
  · exact slice _ 14 3 S05r014 s (by omega) h14
  by_cases h17 : s < 20
  · exact slice _ 17 3 S05r017 s (by omega) h17
  by_cases h20 : s < 23
  · exact slice _ 20 3 S05r020 s (by omega) h20
  by_cases h23 : s < 26
  · exact slice _ 23 3 S05r023 s (by omega) h23
  by_cases h26 : s < 29
  · exact slice _ 26 3 S05r026 s (by omega) h26
  by_cases h29 : s < 32
  · exact slice _ 29 3 S05r029 s (by omega) h29
  by_cases h32 : s < 35
  · exact slice _ 32 3 S05r032 s (by omega) h32
  by_cases h35 : s < 38
  · exact slice _ 35 3 S05r035 s (by omega) h35
  by_cases h38 : s < 41
  · exact slice _ 38 3 S05r038 s (by omega) h38
  by_cases h41 : s < 44
  · exact slice _ 41 3 S05r041 s (by omega) h41
  by_cases h44 : s < 47
  · exact slice _ 44 3 S05r044 s (by omega) h44
  by_cases h47 : s < 50
  · exact slice _ 47 3 S05r047 s (by omega) h47
  by_cases h50 : s < 52
  · exact slice _ 50 2 S05r050 s (by omega) h50
  omega

end Gray
