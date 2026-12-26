import Clock
namespace Gray

theorem offset (L z k d j : Nat) (h : 15 < L) (hk : k < L)
    (hd : d ≤ 7) (hj : j ≤ 7) :
    pulse L (z*L+k+1 - d - j*(L-1)) = true ↔
    (k+j = d ∧ j ≤ z) ∨ (k+j = L+d ∧ j ≤ z+1) := by
  have hjL : j*(L-1)+j = j*L := by
    rw [← Nat.mul_succ, show (L-1).succ = L by omega]
  rw [show z*L+k+1 - d - j*(L-1) = z*L+(k+j)+1 - (j*L+d) by omega,
    pulse_iff _ _ _ (by omega), Nat.mul_comm z, Nat.mul_comm j L, Nat.mul_add_mod, Nat.mul_add_mod,
    Nat.mod_eq_of_lt (show d < L by omega)]
  have mono : ∀ u v : Nat, u*L ≤ v*L ↔ u ≤ v := fun u v =>
    Nat.mul_le_mul_right_iff (by omega)
  rw [Nat.mul_comm L j, Nat.mul_comm L z]
  by_cases H : k+j < L
  · rw [Nat.mod_eq_of_lt H]
    have := mono j z
    omega
  · rw [Nat.mod_eq_sub_mod (by omega : L ≤ k+j), Nat.mod_eq_of_lt (by omega : k+j-L < L)]
    have e := mono j (z+1)
    rw [Nat.succ_mul] at e
    omega

end Gray
