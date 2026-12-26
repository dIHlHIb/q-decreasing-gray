import LeadLength
namespace Gray

def Language (q n : Nat) : Lang := fun w => w.length = n ∧ Decreasing q w

theorem free (q n : Nat) (hq : 2 ≤ q) :
    words (q+2) n false (n+1) = Language q n := by
  funext w
  apply propext
  by_cases e : w.length = n
  · subst n
    rw [(scan q hq w).1 _ (by omega)]
    simp [Language, Nat.lt_succ_of_le (lead_length w)]
  · exact iff_of_false (fun h => e (word_length h)) (fun h => e h.1)

end Gray
