import AreaStarts
namespace Gray

theorem start_walk (n : Nat) : Span (Starts n) (A n) (E n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rw [← area_starts]
    by_cases h : 3 ≤ n
    · have p := core_rows (n := n) ih 3 0 rfl h rfl
      have t : T n 3 = E n := by
        obtain ⟨m,rfl⟩ : ∃ m, n = m+3 := ⟨n-3,by omega⟩
        unfold T Y
        rw [Nat.add_sub_cancel]
        rfl
      have b : beginAt n 3 = A n := by
        unfold beginAt
        split
        · subst n; rfl
        · obtain ⟨m,rfl⟩ : ∃ m, n = m+4 := ⟨n-4,by omega⟩
          unfold T Y
          rw [Nat.add_sub_cancel]
          rfl
      rw [t,b] at p
      exact p
    · have p := (zero_walk n).reframe (region 3) (by
        intro d j w hw; unfold Cell at hw; unfold region zeroCell; omega)
      rcases (by omega : n = 0 ∨ n = 1 ∨ n = 2) with rfl|rfl|rfl <;> exact p

end Gray
