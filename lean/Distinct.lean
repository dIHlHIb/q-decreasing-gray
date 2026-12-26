import TailPath
namespace Gray

theorem ends_distinct {m : Nat} (h : 3 ≤ m) : A m ≠ E m := by
  obtain ⟨t,rfl⟩ : ∃ t, m = t+3 := ⟨m-3,by omega⟩
  cases t with
  | zero => decide
  | succ t =>
    cases t with
    | zero => decide
    | succ t => simp [A,E]

end Gray
