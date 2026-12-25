import Mathlib.Init

def zhouIsPrime (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

def zhouPredecessor (p q : Nat) : Prop :=
  zhouIsPrime q ∧ q < p ∧ ∃ a b : Nat, p - q = 2 ^ a * 3 ^ b

def zhouPrimeAt (n p : Nat) : Prop :=
  zhouIsPrime p ∧ ∃ ps : List Nat, ps.Nodup ∧ ps.length = n ∧
    ∀ k : Nat, k ∈ ps ↔ zhouIsPrime k ∧ k ≤ p

def zhouGreatest (p q : Nat) : Prop :=
  zhouPredecessor p q ∧ ∀ r : Nat, zhouPredecessor p r → r ≤ q

def wishpool_target_prop : Prop :=
  let values : List Nat :=
    [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,
     97,101,103,107,109,109,127,131,137,137,149,151,157,163,167,173,179,
     179,191,193,197,199,211,223,227,229,233,239,239,251,257,263,269,271]
  ∀ i : Fin values.length, ∃ p : Nat,
    zhouPrimeAt (i.val + 2) p ∧ zhouGreatest p (values.get i)
