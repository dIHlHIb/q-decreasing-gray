import Source
namespace Gray

def follows (L : Nat) : Nat → List Nat → Bool
  | r, [] => decide (9*L+6 < r)
  | r, i::is => source i && agree L (i/200) r (i%200) && follows L (r+1) is

def mapped (L : Nat) := follows L 0

theorem follows_sound {L : Nat} (hl : 9 ≤ L) (hl' : L ≤ 18) {r : Nat}
    {is : List Nat} (e : follows L r is = true)
    (s : Nat) (lo : r ≤ s) (hi : s ≤ 9*L+6) : Field L s := by
  induction is generalizing r with
  | nil =>
    simp [follows] at e
    omega
  | cons i is ih =>
    rw [follows] at e
    obtain ⟨⟨a,b⟩,c⟩ := (by simpa only [Bool.and_eq_true] using e :
      (source i = true ∧ agree L (i/200) r (i%200) = true) ∧ follows L (r+1) is = true)
    by_cases h : r = s
    · subst r
      obtain ⟨l,u,p⟩ := source_sound a
      exact field_eq hl hl' l u b p
    · exact ih c (by omega)

end Gray
