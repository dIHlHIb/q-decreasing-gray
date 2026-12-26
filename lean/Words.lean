import Depth
namespace Gray

def words (L : Nat) : Nat → Bool → Nat → Lang
  | 0, _, _ => fun w => w = []
  | r+1, z, p => branch (words L r true ((if z then p else 0) + (L-2)))
      (if p ≤ 1 then fun _ => False else words L r false (p-1))

theorem word_length {L r z p w} (h : words L r z p w) : w.length = r := by
  induction r generalizing z p w with
  | zero => change w = [] at h; simp [h]
  | succ r ih =>
    rw [words] at h
    cases w with
    | nil => contradiction
    | cons b w =>
      cases b
      · exact congrArg Nat.succ (ih h)
      · simp only [branch] at h
        split at h
        · contradiction
        · exact congrArg Nat.succ (ih h)

end Gray
