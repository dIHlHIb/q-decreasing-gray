import Slice
import S04r000
import S04r008
import S04r011
import S04r014
import S04r017
import S04r020
import S04r023
import S04r026
import S04r029
import S04r032
import S04r035
import S04r038
import S04r041
namespace Gray

set_option maxHeartbeats 3000000
theorem Grid04 : Grid 4 [0, 1, 4, 7, 10, 13, 16, 19, 22] (fun top t => passes two 16 top t = true) := by
  apply rows
  intro s hs
  change s ≤ 42 at hs
  by_cases h0 : s < 8
  · exact slice _ 0 8 S04r000 s (by omega) h0
  by_cases h8 : s < 11
  · exact slice _ 8 3 S04r008 s (by omega) h8
  by_cases h11 : s < 14
  · exact slice _ 11 3 S04r011 s (by omega) h11
  by_cases h14 : s < 17
  · exact slice _ 14 3 S04r014 s (by omega) h14
  by_cases h17 : s < 20
  · exact slice _ 17 3 S04r017 s (by omega) h17
  by_cases h20 : s < 23
  · exact slice _ 20 3 S04r020 s (by omega) h20
  by_cases h23 : s < 26
  · exact slice _ 23 3 S04r023 s (by omega) h23
  by_cases h26 : s < 29
  · exact slice _ 26 3 S04r026 s (by omega) h26
  by_cases h29 : s < 32
  · exact slice _ 29 3 S04r029 s (by omega) h29
  by_cases h32 : s < 35
  · exact slice _ 32 3 S04r032 s (by omega) h32
  by_cases h35 : s < 38
  · exact slice _ 35 3 S04r035 s (by omega) h35
  by_cases h38 : s < 41
  · exact slice _ 38 3 S04r038 s (by omega) h38
  by_cases h41 : s < 43
  · exact slice _ 41 2 S04r041 s (by omega) h41
  omega

end Gray
