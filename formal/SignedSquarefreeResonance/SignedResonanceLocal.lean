import Std

/-!
Finite local residue checks from the signed squarefree factorial resonance proof.
The full gap-pair sieve (7,559,750 pairs) is checked by the separate JavaScript
certificate, not formalized in this file. The analytic ERH bound and transfer
theorems are also outside the scope of this file.
-/

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace SignedSquarefreeResonance

def factorStep (q t D j : Nat) (uv : Nat × Nat) : Nat × Nat :=
  ((j * uv.1 + q*q - D * uv.2) % q,
   (uv.1 + (t+j)*uv.2) % q)

def prod (q t D len : Nat) (left : Bool) : Nat × Nat :=
  (List.range len).foldl (fun uv i =>
    let j := if left then (q - (i % q)) % q else (i+1) % q
    factorStep q t D j uv) (1,0)

def roots (q t D : Nat) : List Nat :=
  (List.range q).filter (fun w => (w*w + D + q*q - t*w) % q == 0)

def occurs (h l q w : Nat) : Nat :=
  ((List.range h).filter (fun i => i % q == w)).length +
  ((List.range l).filter (fun j => (w+j+1)%q == 0)).length

def allowed (h l q t D : Nat) : Bool :=
  let rt := roots q t D
  let A := prod q t D h true
  let B := prod q t D l false
  A.2 == 0 && B.2 == 0 && !(A.1 == 0 && B.1 == 0) &&
    rt.all (fun w => occurs h l q w < (if rt.length == 2 then 2 else 3))

def possibleTrace (h l q t : Nat) : Bool :=
  (List.range q).any (fun D => allowed h l q t D)

def traceList (h l q : Nat) : List Nat :=
  (List.range q).filter (possibleTrace h l q)

def h4centerAllowed (l q D : Nat) : Bool :=
  let t := 3 % q
  let cut := max 4 ((4+l)/3)
  (! (q <= cut) || (roots q t D).isEmpty) &&
    (prod q t D l false).2 == 0

def h4otherAllowed (l q t D : Nat) : Bool :=
  let rhs := ((t+q-1) % q) * ((t+q-2) % q) % q
  allowed 4 l q t D && (2*D)%q == rhs

def h4centerPossible (l q : Nat) : Bool :=
  (List.range q).any (h4centerAllowed l q)

def h4otherPossible (l q : Nat) : Bool :=
  (List.range q).any (fun t =>
     (List.range q).any (h4otherAllowed l q t))

theorem center_8 : h4centerPossible 8 23 = false := by decide
theorem center_12 : h4centerPossible 12 5 = false := by decide
theorem center_20 : h4centerPossible 20 7 = false := by decide
theorem center_56 : h4centerPossible 56 11 = false := by decide
theorem center_60 : h4centerPossible 60 7 = false := by decide
theorem center_80 : h4centerPossible 80 13 = false := by decide
theorem center_360 : h4centerPossible 360 11 = false := by decide

theorem other_8 : h4otherPossible 8 7 = false := by decide
theorem other_12 : h4otherPossible 12 5 = false := by decide
theorem other_20 : h4otherPossible 20 5 = false := by decide
theorem other_56 : h4otherPossible 56 5 = false := by decide
theorem other_60 : h4otherPossible 60 5 = false := by decide
theorem other_80 : h4otherPossible 80 5 = false := by decide
theorem other_360 : h4otherPossible 360 5 = false := by decide

theorem pair_12_28 : traceList 12 28 13 = [] := by decide
theorem pair_28_60 : traceList 28 60 29 = [] := by decide

theorem trace_2 : traceList 8 52 2 = [1] := by decide
theorem trace_3 : traceList 8 52 3 = [1] := by decide
theorem trace_5 : traceList 8 52 5 = [2] := by decide
theorem trace_7 : traceList 8 52 7 = [0] := by decide
theorem trace_11 : traceList 8 52 11 = [10] := by decide
theorem trace_17 : traceList 8 52 17 = [15] := by decide

def traceCondition (t : Int) : Bool :=
  t % 2 == 1 && t % 3 == 1 && t % 5 == 2 && t % 7 == 0 &&
  t % 11 == 10 && t % 17 == 15

def boundedTracePossible : Bool :=
  (List.range 2229).any (fun i => traceCondition ((i : Int)-1114))

theorem no_bounded_trace : boundedTracePossible = false := by decide


theorem allowed_trace_mem (h l q t D : Nat) (ht:t<q) (hD:D<q)
    (ha : allowed h l q t D = true) : t ∈ traceList h l q := by
  apply List.mem_filter.mpr
  constructor
  · exact List.mem_range.mpr ht
  · exact List.any_eq_true.mpr ⟨D,List.mem_range.mpr hD,ha⟩

theorem no_allowed_from_empty (h l q t D : Nat) (ht:t<q) (hD:D<q)
    (he:traceList h l q=[]) : allowed h l q t D=false := by
  cases ha:allowed h l q t D with
  | false => rfl
  | true =>
    have hm := allowed_trace_mem h l q t D ht hD ha
    rw [he] at hm
    simp at hm

theorem center_excludes (l q D : Nat) (hD:D<q)
    (hn:h4centerPossible l q=false) : ¬h4centerAllowed l q D=true := by
  exact List.any_eq_false.mp hn D (List.mem_range.mpr hD)

theorem other_excludes (l q t D : Nat) (ht:t<q) (hD:D<q)
    (hn:h4otherPossible l q=false) : ¬h4otherAllowed l q t D=true := by
  have h := List.any_eq_false.mp hn t (List.mem_range.mpr ht)
  intro ha
  apply h
  exact List.any_eq_true.mpr ⟨D,List.mem_range.mpr hD,ha⟩

theorem no_trace_in_interval (t : Int) (hl:-1114≤t) (hr:t≤1114) :
    ¬ traceCondition t=true := by
  let i := (t+1114).toNat
  have hx : 0≤t+1114 := by omega
  have hi : i<2229 := (Int.toNat_lt hx).mpr (by omega)
  have hti : (i:Int)-1114=t := by
    dsimp [i]
    rw [Int.toNat_of_nonneg hx]
    omega
  have hn := List.any_eq_false.mp no_bounded_trace i (List.mem_range.mpr hi)
  rw [hti] at hn
  exact hn


#print axioms center_8
#print axioms center_12
#print axioms center_20
#print axioms center_56
#print axioms center_60
#print axioms center_80
#print axioms center_360
#print axioms other_8
#print axioms other_12
#print axioms other_20
#print axioms other_56
#print axioms other_60
#print axioms other_80
#print axioms other_360
#print axioms pair_12_28
#print axioms pair_28_60
#print axioms trace_2
#print axioms trace_3
#print axioms trace_5
#print axioms trace_7
#print axioms trace_11
#print axioms trace_17
#print axioms no_bounded_trace
#print axioms allowed_trace_mem
#print axioms no_allowed_from_empty
#print axioms center_excludes
#print axioms other_excludes
#print axioms no_trace_in_interval

end SignedSquarefreeResonance
