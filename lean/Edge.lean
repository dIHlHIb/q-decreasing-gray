import EdgeSelf
namespace Gray

theorem decode {n : Nat} {x y : Word} (l : x.length = y.length)
    (e : edge n (code x) (code y) = true) : Flip x y := by
  induction n generalizing x y with
  | zero => simp [edge] at e
  | succ n ih =>
    cases x <;> cases y <;> try simp at l
    · simp [edge_self] at e
    rename_i b x c y
    have eq : ∀ (b : Bool) (w : Word), code (b::w) / 2 = code w := by
      intro a w; cases a <;> simp <;> omega
    have md : ∀ (b : Bool) (w : Word), code (b::w) % 2 = b.toNat := by
      intro a w; cases a <;> simp <;> omega
    rw [edge, eq, eq, md, md] at e
    by_cases h : b = c
    · subst c
      exact (ih l (by simpa using e)).cons b
    · have h' : c = !b := by revert h; cases b <;> cases c <;> simp
      have ne : b.toNat ≠ c.toNat := by revert h; cases b <;> cases c <;> simp
      have eq' := inj l (by simpa [ne] using e)
      exact ⟨[], x, b, rfl, by simp [h',eq']⟩

end Gray
