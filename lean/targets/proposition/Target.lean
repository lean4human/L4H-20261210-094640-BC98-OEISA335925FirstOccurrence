import Mathlib

/-- OEIS A335925 with an auxiliary value at index zero. -/
def a335925 : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | n + 2 => a335925 ((n + 1) / a335925 (n + 1)) + 1
termination_by n => n
decreasing_by
  · omega
  · exact lt_of_le_of_lt (Nat.div_le_self _ _) (by omega)

/-- OEIS A000522 with its original indexing from zero. -/
def a000522 : ℕ → ℕ
  | 0 => 1
  | r + 1 => (r + 1) * a000522 r + 1

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 1 ≤ m →
    a335925 (a000522 (m - 1)) = m ∧
      ∀ k : ℕ, 1 ≤ k → a335925 k = m → a000522 (m - 1) ≤ k
