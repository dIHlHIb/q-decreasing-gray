import ToList
namespace Gray

theorem certified {q k : Nat} {T : Table} {xs : List Nat} (hq : 2 ≤ q)
    (e : clockCover (smallPeriod (q+2)) xs)
    (g : Grid (smallPeriod (q+2)) xs (fun top t => passes T (2^k) top t = true))
    (n : Nat) :
    ∃ ws, Listing q n ws ∧ ∀ x, ws.head? = some x ∨ ws.getLast? = some x → Short k x := by
  obtain ⟨x,y,h,a,b⟩ := initial (by omega : 4 ≤ q+2) e g n
  rw [free q n hq] at h
  obtain ⟨ws,H,f,l⟩ := toList h
  refine ⟨ws,H,?_⟩
  intro u hu
  simp [f,l] at hu
  rcases hu with rfl|rfl <;> assumption

end Gray
