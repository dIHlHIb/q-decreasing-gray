import Initial
namespace Gray

abbrev Z (n : Nat) : Word := List.replicate n false
abbrev O (n : Nat) : Word := List.replicate n true
def Boundary (v : Word) := v = [] ∨ ∃ t, v = false :: t

def First (q : Nat) (w : Word) : Prop :=
  ∀ (v : Word) (a b : Nat), 0 < a → Boundary v →
    w = Z a ++ O b ++ v → 0 < b → b < q * a

def After (q : Nat) (w : Word) : Prop :=
  ∀ (u v : Word), w = u ++ true :: v → First q v

theorem runs (q : Nat) (w : Word) : Decreasing q w ↔ First q w ∧ After q w := by
  constructor
  · intro h
    refine ⟨fun v a b ha hv e => h [] v a b ha (.inl rfl) hv e, ?_⟩
    intro u v e t a b ha ht f
    apply h (u ++ [true]) t a b ha (.inr ⟨u,rfl⟩) ht
    simp [e,f,Z,O]
  · rintro ⟨h,g⟩ u v a b ha (rfl|⟨t,rfl⟩) hv e
    · exact h v a b ha hv e
    · exact g t (Z a ++ O b ++ v) (by simpa [Z,O] using e) v a b ha hv rfl

end Gray
