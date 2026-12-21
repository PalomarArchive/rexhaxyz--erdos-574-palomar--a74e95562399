module

public import Mathlib

@[expose] public section

open Filter Topology SimpleGraph

namespace Erdos574

/-- `HasCyc ℓ G` holds if `G` contains a cycle of length `ℓ`. -/
def HasCyc {V : Type*} (ℓ : ℕ) (G : SimpleGraph V) : Prop :=
  ∃ f : ℕ → V, Set.InjOn f (Finset.range ℓ) ∧
    ∀ i < ℓ, G.Adj (f i) (f ((i + 1) % ℓ))

/-- `CycFree F G` holds if `G` contains no cycle of length `ℓ ≥ 3` with `ℓ ∈ F`. -/
def CycFree {V : Type*} (F : Set ℕ) (G : SimpleGraph V) : Prop :=
  ∀ ℓ ∈ F, 3 ≤ ℓ → ¬ HasCyc ℓ G

open Classical in
/-- `ex n F` is the maximum number of edges of a simple graph on `n` vertices containing no
cycle of length `ℓ ≥ 3` with `ℓ ∈ F`. -/
noncomputable def ex (n : ℕ) (F : Set ℕ) : ℕ :=
  sSup {m : ℕ | ∃ G : SimpleGraph (Fin n), CycFree F G ∧ Fintype.card G.edgeSet = m}

/-- The forbidden cycle lengths `{2k - 1, 2k}`. -/
def Fk (k : ℕ) : Set ℕ := {2 * k - 1, 2 * k}

/-- Disproof of Erdős Problem #574: it is false that for every `k ≥ 2`, the extremal edge
count `ex n {2k - 1, 2k}` is asymptotic to `(n / 2) ^ (1 + 1 / k)`. -/
theorem erdos574_false :
    ¬ ∀ k ≥ 2, Tendsto (fun n => (ex n (Fk k) : ℝ) / ((n : ℝ) / 2) ^ (1 + 1 / (k : ℝ)))
      atTop (𝓝 1) := by
  sorry

end Erdos574
