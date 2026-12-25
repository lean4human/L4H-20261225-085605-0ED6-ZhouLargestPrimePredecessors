import Target
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.List.Nodup
import Mathlib.Data.List.ProdSigma

theorem ZhouPredecessors.prime_iff (p : Nat) : Nat.Prime p ↔ zhouIsPrime p := by
  constructor
  · intro hp
    exact ⟨hp.two_le, hp.eq_one_or_self_of_dvd⟩
  · rintro ⟨bound, divisors⟩
    exact Nat.prime_def_lt.mpr ⟨bound, fun d hd dvd =>
      (divisors d dvd).resolve_right (Nat.ne_of_lt hd)⟩

def ZhouPredecessors.primesThrough (p : Nat) : List Nat :=
  (List.range (p+1)).filter fun q => decide q.Prime

theorem ZhouPredecessors.mem_primesThrough (p q : Nat) :
    q ∈ primesThrough p ↔ zhouIsPrime q ∧ q ≤ p := by
  simp only [primesThrough, List.mem_filter, List.mem_range, Nat.lt_succ_iff,
    decide_eq_true_eq, prime_iff, and_comm]

def ZhouPredecessors.gaps : List Nat :=
  ((List.range 9) ×ˢ (List.range 6)).map fun (a,b) => 2^a * 3^b

theorem ZhouPredecessors.mem_gaps {d : Nat} (bounded : d ≤ 277) :
    d ∈ gaps ↔ ∃ a b : Nat, d = 2^a * 3^b := by
  constructor
  · intro h
    obtain ⟨⟨a,b⟩,_,eq⟩ := List.mem_map.mp h
    exact ⟨a,b,eq.symm⟩
  · rintro ⟨a,b,rfl⟩
    have h2 : 0 < 2^a := Nat.pow_pos (by decide)
    have h3 : 0 < 3^b := Nat.pow_pos (by decide)
    have ba : a < 9 := by
      by_contra! large
      have pow : 2^9 ≤ 2^a := Nat.pow_le_pow_right (by decide) large
      have mul : 2^a ≤ 2^a * 3^b := Nat.le_mul_of_pos_right _ h3
      omega
    have bb : b < 6 := by
      by_contra! large
      have pow : 3^6 ≤ 3^b := Nat.pow_le_pow_right (by decide) large
      have mul : 3^b ≤ 2^a * 3^b := Nat.le_mul_of_pos_left _ h2
      omega
    exact List.mem_map.mpr ⟨(a,b), List.mem_product.mpr
      ⟨List.mem_range.mpr ba,List.mem_range.mpr bb⟩, rfl⟩

def ZhouPredecessors.candidates (p : Nat) : List Nat :=
  (primesThrough p).filter fun q => decide (q < p ∧ p-q ∈ gaps)

theorem ZhouPredecessors.mem_candidates {p : Nat} (bound : p ≤ 277) (q : Nat) :
    q ∈ candidates p ↔ zhouPredecessor p q := by
  have specific := mem_gaps (d := p-q) (by omega)
  simp only [candidates, List.mem_filter, mem_primesThrough, decide_eq_true_eq,
    specific, zhouPredecessor]
  exact ⟨fun h => ⟨h.1.1,h.2.1,h.2.2⟩,
    fun h => ⟨⟨h.1, Nat.le_of_lt h.2.1⟩,h.2.1,h.2.2⟩⟩

def ZhouPredecessors.indices : List Nat :=
  [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277]

def ZhouPredecessors.values : List Nat :=
  [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 109, 127, 131, 137, 137, 149, 151, 157, 163, 167, 173, 179, 179, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 239, 251, 257, 263, 269, 271]

theorem ZhouPredecessors.kernel_table :
    ∀ i : Fin values.length,
      let j : Fin indices.length := ⟨i.val, i.isLt⟩
      let p := indices.get j
      let q := values.get i
      p ≤ 277 ∧ p.Prime ∧ (primesThrough p).length = i.val + 2 ∧
        q ∈ candidates p ∧ (candidates p).all (fun r => decide (r ≤ q)) = true := by
  decide +kernel

theorem wishpool_solution : wishpool_target_prop := by
  change ∀ i : Fin ZhouPredecessors.values.length, ∃ p : Nat,
    zhouPrimeAt (i.val + 2) p ∧ zhouGreatest p (ZhouPredecessors.values.get i)
  intro i
  let j : Fin ZhouPredecessors.indices.length := ⟨i.val, i.isLt⟩
  let p := ZhouPredecessors.indices.get j
  obtain ⟨bounded, prime, length, candidate, all⟩ := ZhouPredecessors.kernel_table i
  refine ⟨p, ⟨(ZhouPredecessors.prime_iff _).1 prime, ZhouPredecessors.primesThrough p,
    List.Nodup.filter _ List.nodup_range, length, ZhouPredecessors.mem_primesThrough p⟩,
    ⟨(ZhouPredecessors.mem_candidates bounded _).1 candidate, ?_⟩⟩
  intro r hr
  have mem := (ZhouPredecessors.mem_candidates bounded _).2 hr
  exact of_decide_eq_true (List.all_eq_true.mp all r mem)
