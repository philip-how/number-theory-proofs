import Std

namespace GlobalFactorialComparator

def service (L d x : Int) : Int := min L (max 0 (d+x))
def deficit (L d x : Int) : Int := d+x-service L d x

theorem deficit_negative {L d x : Int} (hL : 0 ≤ L) (h : d+x ≤ 0) :
    deficit L d x = d+x := by
  unfold deficit service
  omega

theorem deficit_nonnegative {L d x : Int} (h : 0 ≤ d+x) :
    deficit L d x = max 0 (d+x-L) := by
  unfold deficit service
  omega

theorem positive_deficit_full_service {L d x : Int}
    (h : 0 < deficit L d x) : service L d x = L := by
  unfold deficit service at *
  omega

-- Once the deficit is nonnegative, it is a discrete queue of capacity 2s.
def step (s b x : Nat) : Nat := b+x-2*s

def smallBusy (s b x : Nat) : Nat :=
  if x ≤ s ∧ 0 < step s b x then 1 else 0

def largeMass (s x : Nat) : Nat := if s < x then x else 0

-- A busy small-arrival reset consumes at least s units of old backlog.
theorem local_potential (s b x : Nat) :
    step s b x + s * smallBusy s b x ≤ b + largeMass s x := by
  by_cases hx : x ≤ s
  · by_cases hb : 0 < step s b x
    · simp [smallBusy, largeMass, hx, hb, show ¬s < x by omega]
      unfold step at *
      omega
    · simp [smallBusy, largeMass, hx, hb, show ¬s < x by omega] <;>
        (unfold step at *; omega)
  · have hs : s < x := by omega
    simp [smallBusy, largeMass, hx, hs] <;>
      (unfold step at *; omega)

def finalBacklog (s b : Nat) : List Nat → Nat
  | [] => b
  | x::xs => finalBacklog s (step s b x) xs

def smallBusyCount (s b : Nat) : List Nat → Nat
  | [] => 0
  | x::xs => smallBusy s b x + smallBusyCount s (step s b x) xs

def totalLargeMass (s : Nat) : List Nat → Nat
  | [] => 0
  | x::xs => largeMass s x + totalLargeMass s xs

-- Finite version of the queue argument, independent of any asymptotics.
theorem queue_potential (s b : Nat) (xs : List Nat) :
    finalBacklog s b xs + s * smallBusyCount s b xs
      ≤ b + totalLargeMass s xs := by
  induction xs generalizing b with
  | nil => simp [finalBacklog, smallBusyCount, totalLargeMass]
  | cons x xs ih =>
    simp only [finalBacklog, smallBusyCount, totalLargeMass, Nat.mul_add]
    have hlocal := local_potential s b x
    have htail := ih (step s b x)
    omega

-- Count all positive post-reset deficits, not only small-arrival ones.
def positiveBusy (s b x : Nat) : Nat :=
  if 0 < step s b x then 1 else 0

def positiveBusyCount (s b : Nat) : List Nat → Nat
  | [] => 0
  | x::xs => positiveBusy s b x + positiveBusyCount s (step s b x) xs

theorem local_all_busy (s b x : Nat) :
    step s b x + s * positiveBusy s b x ≤ b + 2 * largeMass s x := by
  by_cases h : 0 < step s b x
  · by_cases hx : s < x
    · simp [positiveBusy, largeMass, h, hx]
      unfold step at *
      omega
    · simp [positiveBusy, largeMass, h, hx]
      unfold step at *
      omega
  · by_cases hx : s < x
    · simp [positiveBusy, largeMass, h, hx] <;>
        (unfold step at *; omega)
    · simp [positiveBusy, largeMass, h, hx] <;>
        (unfold step at *; omega)

theorem all_busy_potential (s b : Nat) (xs : List Nat) :
    finalBacklog s b xs + s * positiveBusyCount s b xs
      ≤ b + 2 * totalLargeMass s xs := by
  induction xs generalizing b with
  | nil => simp [finalBacklog, positiveBusyCount, totalLargeMass]
  | cons x xs ih =>
    simp only [finalBacklog, positiveBusyCount, totalLargeMass, Nat.mul_add]
    have hlocal := local_all_busy s b x
    have htail := ih (step s b x)
    omega

#print axioms deficit_negative
#print axioms deficit_nonnegative
#print axioms positive_deficit_full_service
#print axioms local_potential
#print axioms queue_potential
#print axioms local_all_busy
#print axioms all_busy_potential

end GlobalFactorialComparator
