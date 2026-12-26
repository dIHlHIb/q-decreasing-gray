import LegalZero
namespace Gray

theorem readyTree {T : Table} {L n} (hl : 4 ≤ L)
    (ih : ∀ r, r < n → ∀ z p, Legal L z p →
      Solved T (tag 3 (actual L r z p)) (words L r z p))
    (h r : Nat) (top z : Bool) (p : Nat) (leg : Legal L z p)
    (rn : r ≤ n) (lt : top = false → r < n) :
    Ready T top (pool h (tree L (h+3) r z p (r+1-p))) (words L r z p) := by
  induction h generalizing r top z p with
  | zero =>
    rw [pool]
    apply Ready.tip
    intro ht _
    rw [depth L 3 0 3]
    exact ih r (lt ht) z p leg
  | succ h ind =>
    cases r with
    | zero =>
      rw [tree, pool]
      apply Ready.tip
      intro ht _
      exact ih 0 (lt ht) z p leg
    | succ r =>
      have px := leg.1
      have e : (if z then r+1+1-p else r+2) - (L-1) =
          r+1-((if z then p else 0)+(L-2)) := by split <;> omega
      have f : r+1+1-p = r+1-(p-1) := by omega
      have ok : top = false → Solved T
          (tag 3 (tree L (h+1+3) (r+1) z p (r+1+1-p))) (words L (r+1) z p) := by
        rw [depth L 3 (h+1) 3]
        exact fun ht => ih _ (lt ht) z p leg
      have left := ind r false true _ (legalZero hl leg) (by omega) (by omega)
      rw [← e] at left
      rw [show h+1+3 = (h+3).succ by omega, tree, words] at ok ⊢
      by_cases hp : p ≤ 1
      · rw [if_pos hp, if_pos hp] at ok ⊢
        exact Ready.node (fun ht _ => ok ht) left (.empty false)
      · rw [if_neg hp, if_neg hp] at ok ⊢
        have right := ind r false false (p-1) ⟨by omega, by simp⟩ (by omega) (by omega)
        rw [← f] at right
        exact Ready.node (fun ht _ => ok ht) left right

end Gray
