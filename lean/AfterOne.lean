import AfterZeros
namespace Gray

theorem after_one (q : Nat) (w : Word) : After q (true::w) ↔ Decreasing q w := by
  rw [runs]
  constructor
  · exact fun h => ⟨h [] w rfl, fun u v e => h (true::u) v (by simp [e])⟩
  · rintro ⟨h,g⟩ (_|⟨b,u⟩) v e
    · exact (List.cons.inj e).2 ▸ h
    · exact g u v (List.cons.inj e).2

end Gray
