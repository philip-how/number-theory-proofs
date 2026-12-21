import Std
/-! Integer arithmetic in the signed cutoff comparisons.
The analytic interpretation of the exponential lower/upper sums is not formalized. -/
namespace SignedSquarefreeResonance

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def expNum (m n N : Nat) : Nat :=
  (List.range (N+1)).foldl (fun acc k =>
    acc + m^k * n^(N-k) * (fact N / fact k)) 0

def expDen (n N : Nat) : Nat := n^N * fact N

def expTailNum (m n N : Nat) : Nat := m^(N+1) * n * (N+2)
def expTailDen (m n N : Nat) : Nat :=
  n^(N+1) * fact N * (N+1) * (n*(N+2)-m)

def upperNum (m n N : Nat) : Nat :=
  expNum m n N * expTailDen m n N + expTailNum m n N * expDen n N
def upperDen (m n N : Nat) : Nat := expDen n N * expTailDen m n N

theorem log_140000_certificate :
    expNum 1185 100 48 > 140000 * expDen 100 48 := by decide
theorem log_22000_certificate :
    expNum 10 1 48 > 22000 * expDen 1 48 := by decide
theorem log_256pi2_certificate :
    upperNum 78 10 48 * 2500 < upperDen 78 10 48 * 256 * 157 * 157 := by decide

theorem first_split_margin : (2632:Nat)^2 < 70000*100 := by decide
theorem table_split_margin :
    ((1881:Nat)*5220+618000)^2 < 11000*100000^2 := by decide
theorem trace_margin : (3120:Nat)*50 < 994*157 := by decide

#print axioms log_140000_certificate
#print axioms log_22000_certificate
#print axioms log_256pi2_certificate
#print axioms first_split_margin
#print axioms table_split_margin
#print axioms trace_margin
end SignedSquarefreeResonance
