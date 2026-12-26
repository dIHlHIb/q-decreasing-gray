import FieldEq
import Extras
import Grid09
import Grid10
namespace Gray

/-- Each reference encodes period K and length s as 200 K + s. -/
def source (i : Nat) : Bool :=
  let K := i / 200
  let s := i % 200
  9 ≤ K && K ≤ 18 && (((K == 9 || K == 10) && s ≤ 9*K+6) || extras.contains i)

theorem source_sound {i : Nat} (h : source i = true) :
    9 ≤ i/200 ∧ i/200 ≤ 18 ∧ Field (i/200) (i%200) := by
  simp only [source, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq,
    List.contains_iff] at h
  refine ⟨h.1.1,h.1.2,?_⟩
  rcases h.2 with ⟨e|e,b⟩|e
  · rw [e]
    exact Grid09 _ (by omega)
  · rw [e]
    exact Grid10 _ (by omega)
  · exact sample_field (List.all_eq_true.mp extrasOK _ e)

end Gray
