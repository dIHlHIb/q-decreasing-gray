import Slice
import S10r000
import S10r008
import S10r011
import S10r014
import S10r017
import S10r020
import S10r023
import S10r026
import S10r029
import S10r032
import S10r035
import S10r038
import S10r041
import S10r044
import S10r047
import S10r050
import S10r053
import S10r056
import S10r059
import S10r062
import S10r065
import S10r068
import S10r071
import S10r074
import S10r077
import S10r080
import S10r083
import S10r086
import S10r089
import S10r092
import S10r095
namespace Gray

set_option maxHeartbeats 3000000
theorem Grid10 : Grid 10 [0, 1, 10, 19, 28, 37, 46, 55, 64] (fun top t => passes many 8 top t = true) := by
  apply rows
  intro s hs
  change s ≤ 96 at hs
  by_cases h0 : s < 8
  · exact slice _ 0 8 S10r000 s (by omega) h0
  by_cases h8 : s < 11
  · exact slice _ 8 3 S10r008 s (by omega) h8
  by_cases h11 : s < 14
  · exact slice _ 11 3 S10r011 s (by omega) h11
  by_cases h14 : s < 17
  · exact slice _ 14 3 S10r014 s (by omega) h14
  by_cases h17 : s < 20
  · exact slice _ 17 3 S10r017 s (by omega) h17
  by_cases h20 : s < 23
  · exact slice _ 20 3 S10r020 s (by omega) h20
  by_cases h23 : s < 26
  · exact slice _ 23 3 S10r023 s (by omega) h23
  by_cases h26 : s < 29
  · exact slice _ 26 3 S10r026 s (by omega) h26
  by_cases h29 : s < 32
  · exact slice _ 29 3 S10r029 s (by omega) h29
  by_cases h32 : s < 35
  · exact slice _ 32 3 S10r032 s (by omega) h32
  by_cases h35 : s < 38
  · exact slice _ 35 3 S10r035 s (by omega) h35
  by_cases h38 : s < 41
  · exact slice _ 38 3 S10r038 s (by omega) h38
  by_cases h41 : s < 44
  · exact slice _ 41 3 S10r041 s (by omega) h41
  by_cases h44 : s < 47
  · exact slice _ 44 3 S10r044 s (by omega) h44
  by_cases h47 : s < 50
  · exact slice _ 47 3 S10r047 s (by omega) h47
  by_cases h50 : s < 53
  · exact slice _ 50 3 S10r050 s (by omega) h50
  by_cases h53 : s < 56
  · exact slice _ 53 3 S10r053 s (by omega) h53
  by_cases h56 : s < 59
  · exact slice _ 56 3 S10r056 s (by omega) h56
  by_cases h59 : s < 62
  · exact slice _ 59 3 S10r059 s (by omega) h59
  by_cases h62 : s < 65
  · exact slice _ 62 3 S10r062 s (by omega) h62
  by_cases h65 : s < 68
  · exact slice _ 65 3 S10r065 s (by omega) h65
  by_cases h68 : s < 71
  · exact slice _ 68 3 S10r068 s (by omega) h68
  by_cases h71 : s < 74
  · exact slice _ 71 3 S10r071 s (by omega) h71
  by_cases h74 : s < 77
  · exact slice _ 74 3 S10r074 s (by omega) h74
  by_cases h77 : s < 80
  · exact slice _ 77 3 S10r077 s (by omega) h77
  by_cases h80 : s < 83
  · exact slice _ 80 3 S10r080 s (by omega) h80
  by_cases h83 : s < 86
  · exact slice _ 83 3 S10r083 s (by omega) h83
  by_cases h86 : s < 89
  · exact slice _ 86 3 S10r086 s (by omega) h86
  by_cases h89 : s < 92
  · exact slice _ 89 3 S10r089 s (by omega) h89
  by_cases h92 : s < 95
  · exact slice _ 92 3 S10r092 s (by omega) h92
  by_cases h95 : s < 97
  · exact slice _ 95 2 S10r095 s (by omega) h95
  omega

end Gray
