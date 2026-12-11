import Mathlib

-- Source eq. (matrix), 1-based indices: M(n)_{ij} = j + n(i-1) for i odd, n i - j + 1 for i even.
def serpEntry (n i j : ℕ) : ℤ :=
  if i % 2 = 1 then (j : ℤ) + (n : ℤ) * ((i : ℤ) - 1) else (n : ℤ) * i - j + 1

-- Source eq. (upper) with k = 1: D_1^+ = Σ_{i=1}^{n-1} M(n)_{i,i+1} (A323724 for n ≥ 2).
def upperSum (n : ℕ) : ℤ := ∑ i ∈ Finset.Icc 1 (n - 1), serpEntry n i (i + 1)

-- Source eq. (lower) with k = 1: D_1^- = Σ_{i=2}^{n} M(n)_{i,i-1} (A323723 for n ≥ 2).
def lowerSum (n : ℕ) : ℤ := ∑ i ∈ Finset.Icc 2 n, serpEntry n i (i - 1)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    Even (lowerSum n) ∧ Even (upperSum n) ∧ upperSum n % 10 ≠ 4
