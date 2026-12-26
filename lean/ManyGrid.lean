import Grid05
import Grid06
import Grid07
import Grid08
import Grid09
import Grid10
import Grid11
import Grid12
import Grid13
import Grid14
import Grid15
import Grid16
import Grid17
import Grid18
import Clocks05
import Clocks06
import Clocks07
import Clocks08
import Clocks09
import Clocks10
import Clocks11
import Clocks12
import Clocks13
import Clocks14
import Clocks15
import Clocks16
import Clocks17
import Clocks18
namespace Gray

theorem many_grid (L : Nat) (lo : 5 ≤ L) (hi : L ≤ 18) :
    ∃ xs, clockCover L xs = true ∧ Grid L xs (fun top t => passes many 8 top t = true) := by
  rcases (by omega : L = 5 ∨ L = 6 ∨ L = 7 ∨ L = 8 ∨ L = 9 ∨ L = 10 ∨ L = 11 ∨ L = 12 ∨ L = 13 ∨ L = 14 ∨ L = 15 ∨ L = 16 ∨ L = 17 ∨ L = 18) with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨_,Clocks05,Grid05⟩
  · exact ⟨_,Clocks06,Grid06⟩
  · exact ⟨_,Clocks07,Grid07⟩
  · exact ⟨_,Clocks08,Grid08⟩
  · exact ⟨_,Clocks09,Grid09⟩
  · exact ⟨_,Clocks10,Grid10⟩
  · exact ⟨_,Clocks11,Grid11⟩
  · exact ⟨_,Clocks12,Grid12⟩
  · exact ⟨_,Clocks13,Grid13⟩
  · exact ⟨_,Clocks14,Grid14⟩
  · exact ⟨_,Clocks15,Grid15⟩
  · exact ⟨_,Clocks16,Grid16⟩
  · exact ⟨_,Clocks17,Grid17⟩
  · exact ⟨_,Clocks18,Grid18⟩

end Gray
