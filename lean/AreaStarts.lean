import FirstOne
namespace Gray

theorem area_starts (n : Nat) : area n (region 3) = Starts n := by
  funext w
  apply propext
  constructor
  · rintro ⟨d,j,v,c,_,rfl⟩
    rcases c with ⟨rfl,rfl,rfl⟩|⟨hd,hj,h,vb,vl,vd⟩
    · change Starts n (Z n)
      exact ⟨by cases n; exact .inl rfl; exact .inr ⟨_,rfl⟩,by simp [Z],zero_word _ _⟩
    unfold Starts stamp
    refine ⟨?_,?_,(block (by omega : 0 < d-j) hj vb).mpr ⟨by omega,vd⟩⟩
    · rw [show d-j = (d-j-1)+1 by omega]
      exact .inr ⟨_,rfl⟩
    · simp [Z,O,vl]
      omega
  · rintro ⟨hb,hl,h⟩
    rcases first_one w with hz|⟨a,t,eq⟩
    · rw [hl] at hz
      exact ⟨0,0,Z n,.inl ⟨rfl,rfl,rfl⟩,.inl rfl,hz⟩
    have ha : 0 < a := by
      cases a with
      | zero => rcases hb with rfl|⟨v,rfl⟩ <;> simp [Z] at eq
      | succ a => omega
    obtain ⟨v,hv,e⟩ := lead_split t
    let j := lead true t + 1
    have hj : 0 < j := Nat.succ_pos _
    have f : w = Z a ++ O j ++ v := by
      rw [List.append_assoc,eq]
      exact congrArg (fun x => Z a ++ true::x) e
    rw [f] at h hl
    obtain ⟨b,vd⟩ := (block ha hj hv).mp h
    simp only [Z,O,List.length_append,List.length_replicate] at hl
    refine ⟨a+j,j,v,.inr ⟨by omega,hj,by omega,hv,by omega,vd⟩,.inr (by omega),?_⟩
    simpa [stamp] using f

end Gray
