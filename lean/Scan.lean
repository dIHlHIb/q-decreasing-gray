import ZeroExtend
namespace Gray

theorem scan (q : Nat) (hq : 2 ≤ q) (w : Word) :
    (∀ p, 0 < p → (words (q+2) w.length false p w ↔
      lead true w < p ∧ Decreasing q w)) ∧
    (∀ a, 0 < a → (words (q+2) w.length true (q*a) w ↔
      Decreasing q (Z a ++ w))) := by
  induction w with
  | nil =>
    have d : Decreasing q [] := zero_word q 0
    simp [words,lead,d,zero_word]
  | cons b w ih =>
    obtain ⟨B,F⟩ := ih
    cases b
    · constructor
      · intro p hp
        simp only [List.length_cons, words, branch, Bool.false_eq_true, if_false,
          Nat.zero_add, Nat.add_sub_cancel, lead, Bool.false_beq, Bool.not_true, hp, true_and]
        simpa using F 1 (by decide)
      · intro a ha
        rw [zero_extend]
        have eq := F (a+1) (by omega)
        rw [Nat.mul_succ] at eq
        simpa [words,branch] using eq
    · constructor
      · intro p hp
        simp only [List.length_cons,words,branch,dec_one,lead,beq_self_eq_true,if_true]
        split
        · simp; omega
        · rw [B _ (by omega)]
          exact and_congr_left' (by omega)
      · intro a ha
        have h := Nat.mul_le_mul_left q (show 1 ≤ a by omega)
        rw [zero_one q ha, List.length_cons, words, branch, if_neg (by omega), B _ (by omega)]
        exact and_congr_left' (by omega)

end Gray
