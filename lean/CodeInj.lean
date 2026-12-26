import CodeCons
namespace Gray

theorem inj {x y : Word} (l : x.length = y.length) (e : code x = code y) : x = y := by
  induction x generalizing y with
  | nil => simpa using l.symm
  | cons b x ih =>
    cases y with
    | nil => simp at l
    | cons c y =>
      simp at l
      cases b <;> cases c <;> simp at e ⊢ <;> first | omega | exact ih l (by omega)

end Gray
