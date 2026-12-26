import Stripe
namespace Gray

def E : Nat → Word
  | 0 => []
  | 1 => [false]
  | 2 => [false,false]
  | k+3 => false :: false :: true :: E k

def A : Nat → Word
  | 0 => []
  | k+1 => false :: E k

def X (n d j : Nat) := stamp d j (A (n-d))
def Y (n d j : Nat) := stamp d j (E (n-d))
def T (n d : Nat) := Y n d 1
def S (n d : Nat) := stamp d 1 (Z (n-d))
def IH (n : Nat) := ∀ k, k < n → Span (Starts k) (A k) (E k)

theorem vertical {n d j : Nat} (hd : d < n) (hj : j ≤ d) :
    Flip (X n d j) (Y n (d+1) (j+1)) := by
  refine ⟨Z (d-j) ++ O j,E (n-(d+1)),false,?_,?_⟩
  · unfold X stamp
    rw [show n-d = n-(d+1)+1 by omega]
    rfl
  · unfold Y stamp
    rw [show d+1-(j+1) = d-j by omega, List.append_assoc, List.append_assoc]
    have e : ∀ t : Nat, O (t+1) = O t ++ [true] := by
      intro t
      induction t with
      | zero => rfl
      | succ t ih => exact congrArg (List.cons true) ih
    rw [e,List.append_assoc]
    rfl

end Gray
