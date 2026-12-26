import Certified
namespace Gray

/-- The zero-starting part, with the empty word at length zero. -/
def Starts (n : Nat) : Lang := fun w => Boundary w ∧ w.length = n ∧ Decreasing 1 w

def stamp (d j : Nat) (v : Word) := Z (d-j) ++ O j ++ v

def Cell (n d j : Nat) (v : Word) : Prop :=
  (d = 0 ∧ j = 0 ∧ v = Z n) ∨
  (d ≤ n ∧ 1 ≤ j ∧ 2*j < d ∧ Starts (n-d) v)

abbrev Region := Nat → Nat → Word → Prop

def area (n : Nat) (F : Region) : Lang := fun w =>
  ∃ d j v, Cell n d j v ∧ F d j v ∧ w = stamp d j v

def Walk (n : Nat) (F : Region) (x y : Word) := Span (area n F) x y

theorem contains_one {d j : Nat} (v : Word) (h : 0 < j) : true ∈ stamp d j v := by
  cases j with
  | zero => contradiction
  | succ j => simp [stamp,O,List.replicate_succ]

end Gray
