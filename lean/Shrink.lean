import Offset
namespace Gray

/-- Preserve parity, termination through six levels, and all pulse observations. -/
theorem shrink (L K r : Nat) (h : 18 < L) (hK : 17 ≤ K)
    (hp : L % 2 = K % 2) :
    ∃ s, r % 2 = s % 2 ∧ min r 7 = min s 7 ∧ Sync L K (r+1) (s+1) 7 7 := by
  let z := r / L
  let k := r % L
  have hk : k < L := Nat.mod_lt _ (by omega)
  have er : r = z * L + k := by
    unfold z k
    rw [Nat.mul_comm, Nat.add_comm, Nat.mod_add_div]
  let l := if k ≤ 7 then k else if L ≤ k+7 then K-(L-k) else 8+k%2
  have hl : l < K := by unfold l; split <;> first | omega | split <;> omega
  refine ⟨z*K+l, ?_, ?_, ?_⟩
  · have ep : k%2 = l%2 := by unfold l; split <;> first | omega | split <;> omega
    conv => lhs; rw [er]
    rw [Nat.add_mod, Nat.mul_mod, Nat.add_mod (z*K), Nat.mul_mod z K, hp, ep]
  · by_cases hz : z = 0
    · rw [hz, Nat.zero_mul, Nat.zero_add] at er ⊢
      unfold l
      split <;> first | omega | split <;> omega
    · have := Nat.mul_le_mul_right L (Nat.pos_of_ne_zero hz)
      have := Nat.mul_le_mul_right K (Nat.pos_of_ne_zero hz)
      omega
  · intro d j hd hj
    conv => lhs; rw [er]
    apply Bool.eq_iff_iff.mpr
    rw [offset _ _ _ _ _ (by omega) hk hd hj, offset _ _ _ _ _ (by omega) hl hd hj]
    unfold l
    split <;> first | omega | split <;> omega

end Gray
