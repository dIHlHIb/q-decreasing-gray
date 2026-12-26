import Pattern
namespace Gray

def Legal (L : Nat) (z : Bool) (p : Nat) : Prop :=
  0 < p ∧ (z = true → p % (L-2) = 0)

/-- The Boolean flag singles out the initial language for the endpoint test. -/
def Grid (K : Nat) (xs : List Nat) (P : Bool → Tree → Prop) : Prop :=
  ∀ s, s ≤ 9*K+6 →
    P true (actual K s false (s+1)) ∧
    (∀ z p, Legal K z p → p ≤ 6 → P false (actual K s z p)) ∧
    ∀ z y, y ∈ (if s ≤ 6 then [0] else xs) → P false (tree K 6 s z 7 y)

theorem cover {L : Nat} (h : 4 ≤ L) {xs : List Nat}
    (e : clockCover (smallPeriod L) xs) {P : Bool → Tree → Prop}
    (g : Grid (smallPeriod L) xs P) (r : Nat) :
    P true (actual L r false (r+1)) ∧
    ∀ z p, Legal L z p → P false (actual L r z p) := by
  let K := smallPeriod L
  have hc : close L K := by unfold K smallPeriod close; split <;> omega
  obtain ⟨s,hs,hp,ht,hr⟩ := reduce L r h
  obtain ⟨top,sm,lg⟩ := g s hs
  constructor
  · unfold actual at top ⊢
    rw [simulation hc false (by decide) hp ht
      (show min (r+1) 7 = min (s+1) 7 by omega) (h := 6) hr
        (y := s+1-(s+1)) (by intro d j _ _; simp [pulse])]
    exact top
  · intro z p hleg
    by_cases hsmall : p ≤ 6
    · have hk : Legal K z p := by
        rcases hc with rfl'|⟨hl,_⟩
        · rwa [← rfl']
        refine ⟨hleg.1, fun hz => ?_⟩
        have bad := hleg.2 hz
        rw [Nat.mod_eq_of_lt (by omega)] at bad
        have := hleg.1
        omega
      have hx : Sync L K (r+1-p) (s+1-p) 0 7 := by
        intro d j hd hj
        rw [show d = 0 by omega, Nat.sub_zero, Nat.sub_zero]
        exact hr p j (by omega) hj
      unfold actual
      rw [simulation hc z (by decide) hp ht (u := p) rfl hr hx]
      exact sm z p hk hsmall
    · by_cases hs6 : s ≤ 6
      · have hx : Sync L (smallPeriod L) (r+1-p) 0 0 7 := by
          intro d j _ _
          rw [show r+1-p = 0 by omega]
          simp [pulse]
        unfold actual
        rw [simulation hc z (by decide) hp ht (u := 7) (by omega) hr hx]
        exact lg z 0 (by simp [hs6])
      obtain ⟨y,hy,he⟩ := pattern h e (r+1-p)
      unfold actual
      rw [simulation hc z (by decide) hp ht (u := 7) (by omega) hr he]
      exact lg z y (by simpa [hs6])

end Gray
