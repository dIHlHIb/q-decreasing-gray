import Statement
namespace Gray

/-- A clock stores t+1, using zero for every negative t.
A pulse is D(t). The period is q+2. -/
def pulse (L x : Nat) : Bool := x % L == 1

/-- Equal observations within d ordinary decrements and j long ones. -/
def Sync (L K x y a b : Nat) : Prop :=
  ∀ d j, d ≤ a → j ≤ b →
    pulse L (x - d - j*(L-1)) = pulse K (y - d - j*(K-1))

theorem pulse_iff (L x e : Nat) (h : 2 ≤ L) :
    pulse L (x + 1 - e) = true ↔ e ≤ x ∧ x % L = e % L := by
  unfold pulse
  rw [beq_iff_eq]
  by_cases he : e ≤ x
  · rw [and_iff_right he, show x + 1 - e = (x-e)+1 by omega, Nat.add_mod,
      Nat.mod_eq_of_lt (show 1 < L by omega)]
    have ht := Nat.mod_lt (x-e) (show 0 < L by omega)
    have aux : ((x-e)%L+1)%L = 1 ↔ (x-e)%L = 0 := by
      by_cases h' : (x-e)%L+1 < L
      · rw [Nat.mod_eq_of_lt h']
        omega
      · rw [show (x-e)%L+1 = L by omega, Nat.mod_self]
        omega
    rw [aux]
    have eq := Nat.add_mod (x-e) e L
    rw [Nat.sub_add_cancel he] at eq
    constructor
    · intro h0
      rw [h0, Nat.zero_add, Nat.mod_mod] at eq
      exact eq
    · intro hx
      rw [hx] at eq
      have hu := Nat.mod_lt e (show 0 < L by omega)
      by_cases H : (x-e)%L + e%L < L
      · rw [Nat.mod_eq_of_lt H] at eq
        omega
      · rw [Nat.mod_eq_sub_mod (by omega : L ≤ (x-e)%L + e%L),
          Nat.mod_eq_of_lt (by omega : (x-e)%L + e%L - L < L)] at eq
        omega
  · simp [he, show x + 1 - e = 0 by omega]

end Gray
