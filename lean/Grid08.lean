import Slice
import S08r000
import S08r008
import S08r011
import S08r014
import S08r017
import S08r020
import S08r023
import S08r026
import S08r029
import S08r032
import S08r035
import S08r038
import S08r041
import S08r044
import S08r047
import S08r050
import S08r053
import S08r056
import S08r059
import S08r062
import S08r065
import S08r068
import S08r071
import S08r074
import S08r077
namespace Gray

set_option maxHeartbeats 3000000
theorem Grid08 : Grid 8 [0, 1, 8, 15, 22, 29, 36, 43, 50] (fun top t => passes many 8 top t = true) := by
  apply rows
  intro s hs
  change s ≤ 78 at hs
  by_cases h0 : s < 8
  · exact slice _ 0 8 S08r000 s (by omega) h0
  by_cases h8 : s < 11
  · exact slice _ 8 3 S08r008 s (by omega) h8
  by_cases h11 : s < 14
  · exact slice _ 11 3 S08r011 s (by omega) h11
  by_cases h14 : s < 17
  · exact slice _ 14 3 S08r014 s (by omega) h14
  by_cases h17 : s < 20
  · exact slice _ 17 3 S08r017 s (by omega) h17
  by_cases h20 : s < 23
  · exact slice _ 20 3 S08r020 s (by omega) h20
  by_cases h23 : s < 26
  · exact slice _ 23 3 S08r023 s (by omega) h23
  by_cases h26 : s < 29
  · exact slice _ 26 3 S08r026 s (by omega) h26
  by_cases h29 : s < 32
  · exact slice _ 29 3 S08r029 s (by omega) h29
  by_cases h32 : s < 35
  · exact slice _ 32 3 S08r032 s (by omega) h32
  by_cases h35 : s < 38
  · exact slice _ 35 3 S08r035 s (by omega) h35
  by_cases h38 : s < 41
  · exact slice _ 38 3 S08r038 s (by omega) h38
  by_cases h41 : s < 44
  · exact slice _ 41 3 S08r041 s (by omega) h41
  by_cases h44 : s < 47
  · exact slice _ 44 3 S08r044 s (by omega) h44
  by_cases h47 : s < 50
  · exact slice _ 47 3 S08r047 s (by omega) h47
  by_cases h50 : s < 53
  · exact slice _ 50 3 S08r050 s (by omega) h50
  by_cases h53 : s < 56
  · exact slice _ 53 3 S08r053 s (by omega) h53
  by_cases h56 : s < 59
  · exact slice _ 56 3 S08r056 s (by omega) h56
  by_cases h59 : s < 62
  · exact slice _ 59 3 S08r059 s (by omega) h59
  by_cases h62 : s < 65
  · exact slice _ 62 3 S08r062 s (by omega) h62
  by_cases h65 : s < 68
  · exact slice _ 65 3 S08r065 s (by omega) h65
  by_cases h68 : s < 71
  · exact slice _ 68 3 S08r068 s (by omega) h68
  by_cases h71 : s < 74
  · exact slice _ 71 3 S08r071 s (by omega) h71
  by_cases h74 : s < 77
  · exact slice _ 74 3 S08r074 s (by omega) h74
  by_cases h77 : s < 79
  · exact slice _ 77 2 S08r077 s (by omega) h77
  omega

end Gray
