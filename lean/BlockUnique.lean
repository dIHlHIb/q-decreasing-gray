import LeadZero
namespace Gray

theorem unique_block {a b i j : Nat} {u v : Word} (hb : 0 < b) (hj : 0 < j)
    (hu : Boundary u) (hv : Boundary v)
    (e : Z a ++ O b ++ u = Z i ++ O j ++ v) : a = i ∧ b = j ∧ u = v := by
  have ea := congrArg (lead false) e
  rw [lead_zero _ _ _ hb, lead_zero _ _ _ hj] at ea
  subst i
  rw [List.append_assoc,List.append_assoc] at e
  have e := List.append_cancel_left e
  have eb := congrArg (lead true) e
  rw [lead_one _ hu, lead_one _ hv] at eb
  subst j
  exact ⟨rfl,rfl,List.append_cancel_left e⟩

end Gray
