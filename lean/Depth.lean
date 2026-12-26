import Route
namespace Gray

/-- A tag of depth d ignores all marks strictly below d. -/
theorem depth (L d a b r : Nat) (z : Bool) (p x : Nat) :
    tag d (tree L (a+d) r z p x) = tag d (tree L (b+d) r z p x) := by
  induction d generalizing r z p x with
  | zero => cases r <;> cases a <;> cases b <;> rfl
  | succ d ih =>
    cases r with
    | zero => rfl
    | succ r =>
      simp only [show a+d.succ = (a+d).succ by rfl, show b+d.succ = (b+d).succ by rfl, tree, tag]
      rw [show a.add d = a+d by rfl, show b.add d = b+d by rfl, ih]
      by_cases h : p ≤ 1 <;> simp [h, ih]

end Gray
