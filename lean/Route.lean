import Single
namespace Gray

theorem route_sound {T first g P v e n} (ps : List Piece) (ne : ps ≠ [])
    (H : route T v ps g e first = true) (r : Ready T first g P)
    (len : ∀ w, P w → w.length = n) :
    ∃ x y, Span P x y ∧ (if first then e == code x else edge 8 e (code x)) = true ∧
      code y = v := by
  induction ps generalizing P first g e with
  | nil => contradiction
  | cons p ps ih =>
    obtain ⟨w,i,j⟩ := p
    rw [route] at H
    simp only [Bool.and_eq_true,Bool.not_eq_true',bne_iff_ne] at H
    obtain ⟨⟨⟨⟨hw,nz⟩,req⟩,start⟩,tail⟩ := H
    obtain ⟨A,B,s,⟨x,y,a,hx,hy⟩,b⟩ := r.take w (by intro eq; simp [eq] at hw) nz req
    rw [← hx] at start
    by_cases hn : ps = []
    · subst ps
      simp [route] at tail
      have none := b.done tail.1
      exact ⟨x,y,a.change (fun t => by rw [s.1 t]; simp [none t]),start,hy.trans tail.2⟩
    · obtain ⟨u,z,c,link,hz⟩ := ih hn tail b (fun t ht => len t ((s.1 t).mpr (.inr ht)))
      have ly := len y ((s.1 y).mpr (.inl a.ends.2))
      have lu := len u ((s.1 u).mpr (.inr c.ends.1))
      exact ⟨x,z,a.join c s (decode (n := 8) (ly.trans lu.symm) (by rw [hy]; exact link)),
        start,hz⟩

end Gray
