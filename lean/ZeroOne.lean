import LeadSplit
namespace Gray

theorem zero_one (q : Nat) {a : Nat} (ha : 0 < a) (w : Word) :
    Decreasing q (Z a ++ true::w) ↔ lead true w + 1 < q*a ∧ Decreasing q w := by
  obtain ⟨v,h,e⟩ := lead_split w
  have H := block (q := q) ha (Nat.succ_pos (lead true w)) h
  rw [List.append_assoc] at H
  have d : Decreasing q w ↔ Decreasing q v := by rw [e]; exact dec_ones _ _ _
  rw [d,show Z a ++ true::w = Z a ++ (O (lead true w+1) ++ v) from
    congrArg (fun t => Z a ++ true::t) e]
  exact H

end Gray
