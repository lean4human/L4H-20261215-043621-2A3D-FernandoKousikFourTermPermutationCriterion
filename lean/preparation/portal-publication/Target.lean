import Mathlib

open scoped BigOperators

private noncomputable def fkTraceSum (K : Type) [Field K] (q j : ℕ) : Polynomial K :=
  ∑ i ∈ Finset.range j, (Polynomial.X : Polynomial K) ^ (q ^ i)

private noncomputable def fkBinaryDeterminantOne
    (q : ℕ) (b : Polynomial (ZMod 2)) : Prop :=
  let X : Polynomial (ZMod 2) := Polynomial.X
  let d := q ^ 2
  let P := X ^ d + X + 1
  let a := X ^ q + b + b ^ q
  let c := a + a ^ d
  ∃ u : Polynomial (ZMod 2),
    let M : Matrix (Fin d) (Fin d) (ZMod 2) :=
      fun i j => (((a * u) ^ j.val).modByMonic P).coeff i.val
    u.degree < (d : WithBot ℕ) ∧ (c * u).modByMonic P = 1 ∧ M.det = 1

private noncomputable def fk64Polynomial
    (K : Type) [Field K] (q e : ℕ) : Polynomial K :=
  let s := fkTraceSum K q 2
  let t := fkTraceSum K q e
  Polynomial.X ^ q + t ^ 2 * s ^ (q - 2) + t * s ^ (q - 1)

def wishpool_target_prop : Prop :=
  ∀ (h e : ℕ) (K : Type) [Field K] [Fintype K],
    2 ≤ h → 2 < e → Fintype.card K = (2 ^ h) ^ e →
    let q := 2 ^ h
    Function.Bijective (fk64Polynomial K q e).eval ↔
      e = 4 ∧ h % 12 ≠ 9 ∧
        fkBinaryDeterminantOne q
          (Polynomial.X ^ (q - 2) + Polynomial.X ^ (q - 1))
