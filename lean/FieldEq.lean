import BasisSync
namespace Gray

/-- A row can be reused across periods once the observations agree. -/
theorem field_eq {L K r s : Nat} (hl : 9 ≤ L) (hl' : L ≤ 18)
    (hk : 9 ≤ K) (hk' : K ≤ 18) (e : agree L K r s = true)
    (v : Field K s) : Field L r := by
  obtain ⟨hp,ht,hr⟩ := agree_sync e
  obtain ⟨top,sm,lg⟩ := v
  have hc : close L K := .inr ⟨hl,hk⟩
  refine ⟨?_,?_,?_⟩
  · unfold actual at top ⊢
    rw [simulation hc false (by decide) hp ht
      (show min (r+1) 7 = min (s+1) 7 by omega) (h := 6) hr
        (y := s+1-(s+1)) (by intro d j _ _; simp [pulse])]
    exact top
  · intro z p leg h
    have hz : z = false := by
      cases z
      · rfl
      · have bad := leg.2 rfl
        rw [Nat.mod_eq_of_lt (by omega)] at bad
        have := leg.1
        omega
    subst z
    have hx : Sync L K (r+1-p) (s+1-p) 0 7 := by
      intro d j hd hj
      rw [show d = 0 by omega, Nat.sub_zero, Nat.sub_zero]
      exact hr p j (by omega) hj
    unfold actual
    rw [simulation hc false (by decide) hp ht (u := p) rfl hr hx]
    exact sm false p ⟨leg.1,by simp⟩ h
  · intro z x hx
    by_cases h : r ≤ 6
    · rw [if_pos h,List.mem_singleton] at hx
      subst x
      rw [simulation hc z (by decide) hp ht (u := 7) rfl hr (y := 0)
        (by intro d j _ _; simp [pulse])]
      exact lg z 0 (by rw [if_pos (by omega)]; simp)
    · rw [if_neg h] at hx
      obtain ⟨y,hy,he⟩ := basis_sync hl hl' hk hk' hx
      rw [simulation hc z (by decide) hp ht (u := 7) rfl hr he]
      exact lg z y (by rw [if_neg (by omega)]; exact hy)

end Gray
