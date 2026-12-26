import BlockUnique
namespace Gray

theorem block {q a b : Nat} (ha : 0 < a) (hb : 0 < b) {v : Word} (hv : Boundary v) :
    Decreasing q (Z a ++ O b ++ v) ↔ b < q*a ∧ Decreasing q v := by
  rw [runs]
  apply and_congr
  · constructor
    · exact fun h => h v a b ha hv rfl hb
    · intro bound t i j _ ht e hj
      obtain ⟨rfl,rfl,_⟩ := unique_block hb hj hv ht e
      exact bound
  · rw [List.append_assoc,after_zeros]
    cases b with
    | zero => contradiction
    | succ b => exact (after_one _ (O b ++ v)).trans (dec_ones _ _ _)

end Gray
