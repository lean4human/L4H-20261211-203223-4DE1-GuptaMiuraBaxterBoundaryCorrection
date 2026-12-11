import Mathlib

def wishpool_target_prop : Prop :=
  let countHeightFunctions := fun (d m n : ℕ) =>
    let Cell := Fin m × Fin n
    let adjacent := fun (u v : Cell) =>
      Int.natAbs ((u.1.val : ℤ) - (v.1.val : ℤ)) +
        Int.natAbs ((u.2.val : ℤ) - (v.2.val : ℤ)) = 1
    let countExtrema := fun (h : Cell → ℤ) =>
      Nat.card {u : Cell //
        (∀ v : Cell, adjacent u v → h v = h u + 1) ∨
        (∀ v : Cell, adjacent u v → h v = h u - 1)}
    Nat.card {h : Cell → ℤ //
      (∀ u : Cell, u.1.val = 0 → u.2.val = 0 → h u = 0) ∧
      (∀ u v : Cell, adjacent u v → Int.natAbs (h u - h v) = 1) ∧
      countExtrema h = d}
  let baxter := fun (k : ℕ) =>
    Finset.sum (Finset.range k) (fun i =>
      (Nat.choose (k + 1) i : ℚ) *
        (Nat.choose (k + 1) (i + 1) : ℚ) *
        (Nat.choose (k + 1) (i + 2) : ℚ)) /
      (((k : ℚ) + 1) * (Nat.choose (k + 1) 2 : ℚ))
  let highPolynomialOnBoundary := fun (d n : ℕ) =>
    Finset.sum (Finset.range (d - 1)) (fun i =>
      (-1 : ℚ) ^ i * (Nat.choose (d - 1) (i + 1) : ℚ) *
        (countHeightFunctions d (d - 1 + i) n : ℚ))
  ∀ d : ℕ, 4 ≤ d →
    ∃ c : ℚ, ∀ n : ℕ, d - 1 ≤ n →
      (countHeightFunctions d (d - 2) n : ℚ) - highPolynomialOnBoundary d n =
        c - 4 * baxter (d - 3) * (n : ℚ)
