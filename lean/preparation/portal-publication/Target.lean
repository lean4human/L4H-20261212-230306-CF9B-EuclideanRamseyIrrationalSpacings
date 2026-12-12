import Mathlib

def ramseyCongruentToInterval (t v : ℝ) (bounds : Set ℝ) : Prop :=
  ∃ x ∈ bounds, ∃ z : ℤ, v = x + z*t

def ramseyIrrationalSpacings : Prop :=
  ∀ T A B u₀ q : ℝ, 0 < A → A < B → B < T → 0 < u₀ → 0 < q → Irrational q →
    ∀ bound : ℝ, ∃ R U : ℝ, 0 < R ∧ 0 < U ∧ bound < R ∧ bound < U ∧
      ramseyCongruentToInterval T R (Set.Ioo A B) ∧
      ramseyCongruentToInterval T U {u₀} ∧ U = q*R

def wishpool_target_prop : Prop :=
  ramseyIrrationalSpacings
