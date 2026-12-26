import Many
import Slice
namespace Gray

/-- Representatives of long-decrement pulse patterns for periods 9 to 18. -/
def basis (L : Nat) := [0,1,L,2*L-1,3*L-2,4*L-3,5*L-4,6*L-5,7*L-6]

def Field (L s : Nat) : Prop :=
  let P := fun top t => passes many 8 top t = true
  P true (actual L s false (s+1)) ∧
  (∀ z p, Legal L z p → p ≤ 6 → P false (actual L s z p)) ∧
  ∀ z y, y ∈ (if s ≤ 6 then [0] else basis L) → P false (tree L 6 s z 7 y)

def agree (L K r s : Nat) : Bool :=
  r%2 == s%2 && min r 7 == min s 7 &&
  (List.range 8).all fun d => (List.range 8).all fun j =>
    pulse L (r+1-d-j*(L-1)) == pulse K (s+1-d-j*(K-1))

def samples (i : Nat) : Bool := row many 8 (i/200) (basis (i/200)) (i%200)

theorem agree_sync {L K r s} (h : agree L K r s = true) :
    r%2 = s%2 ∧ min r 7 = min s 7 ∧ Sync L K (r+1) (s+1) 7 7 := by
  simp only [agree,Bool.and_eq_true,beq_iff_eq,List.all_eq_true,List.mem_range] at h
  exact ⟨h.1.1,h.1.2,fun d j hd hj => h.2 d (by omega) j (by omega)⟩

end Gray
