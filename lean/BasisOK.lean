import SampleField
namespace Gray

def matchesBasis (L K : Nat) : Bool :=
  (basis L).all fun x => (basis K).any fun y =>
    (List.range 8).all fun j => pulse L (x-j*(L-1)) == pulse K (y-j*(K-1))

set_option maxHeartbeats 5000000
theorem basisOK : ((List.range' 9 10).all fun L =>
    (List.range' 9 10).all fun K => matchesBasis L K) = true := by decide +kernel

end Gray
