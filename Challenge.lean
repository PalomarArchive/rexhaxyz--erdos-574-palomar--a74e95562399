module

public import Mathlib

@[expose] public section

open Filter Topology SimpleGraph

namespace Erdos574

/-- For `ℓ ≥ 3`, `HasCyc ℓ G` holds if `G` contains a simple cycle of length `ℓ`.
For shorter lengths, the cyclic adjacency condition holds at `ℓ = 0` on any inhabited
vertex type (vacuously) and at `ℓ = 2` whenever `G` has an edge (traversing it back and
forth); `CycFree` restricts attention to `ℓ ≥ 3`. -/
def HasCyc {V : Type*} (ℓ : ℕ) (G : SimpleGraph V) : Prop := sorry

/-- `CycFree F G` holds if `G` contains no cycle of length `ℓ ≥ 3` with `ℓ ∈ F`. -/
def CycFree {V : Type*} (F : Set ℕ) (G : SimpleGraph V) : Prop := sorry

/-- `ex n F` is the maximum number of edges of a simple graph on `n` vertices containing no
cycle of length `ℓ ≥ 3` with `ℓ ∈ F`. -/
noncomputable def ex (n : ℕ) (F : Set ℕ) : ℕ := sorry

/-- The forbidden cycle lengths `{2k - 1, 2k}`. -/
def Fk (k : ℕ) : Set ℕ := sorry

/-- Disproof of Erdős Problem #574: it is false that for every `k ≥ 2`, the extremal edge
count `ex n {2k - 1, 2k}` is asymptotic to `(n / 2) ^ (1 + 1 / k)`. -/
theorem erdos574_false :
    ¬ ∀ k ≥ 2, Tendsto (fun n => (ex n (Fk k) : ℝ) / ((n : ℝ) / 2) ^ (1 + 1 / (k : ℝ)))
      atTop (𝓝 1) := by
  sorry

end Erdos574
