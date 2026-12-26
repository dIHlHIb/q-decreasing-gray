import Extra00
import Extra03
import Extra06
import Extra09
import Extra12
import Extra15
import Extra18
import Extra21
import Extra24
import Extra27
import Extra30
import Extra33
import Extra36
import Extra39
import Extra42
import Extra45
import Extra48
import Extra51
import Extra54
namespace Gray

def extras : List Nat := Extra00Rows ++ Extra03Rows ++ Extra06Rows ++ Extra09Rows ++ Extra12Rows ++ Extra15Rows ++ Extra18Rows ++ Extra21Rows ++ Extra24Rows ++ Extra27Rows ++ Extra30Rows ++ Extra33Rows ++ Extra36Rows ++ Extra39Rows ++ Extra42Rows ++ Extra45Rows ++ Extra48Rows ++ Extra51Rows ++ Extra54Rows

theorem extrasOK : extras.all samples = true := by
  simp only [extras, List.all_append,
    Extra00, Extra03, Extra06, Extra09, Extra12, Extra15, Extra18, Extra21, Extra24, Extra27, Extra30, Extra33, Extra36, Extra39, Extra42, Extra45, Extra48, Extra51, Extra54, Bool.and_self]

end Gray
