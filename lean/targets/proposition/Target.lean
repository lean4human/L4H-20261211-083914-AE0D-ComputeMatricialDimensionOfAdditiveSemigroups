import Mathlib

def wishpool_target_prop : Prop :=
  ∃ compute : List ℕ → ℕ,
    Computable compute ∧
    ∀ generators : List ℕ,
      let S : AddSubmonoid ℕ := AddSubmonoid.closure {g : ℕ | g ∈ generators}
      IsLeast
        {d : ℕ | 0 < d ∧
          ∃ A : Matrix (Fin d) (Fin d) ℚ,
            ∀ n : ℕ,
              n ∈ S ↔ ∀ i j : Fin d, ∃ z : ℤ, (z : ℚ) = (A ^ n) i j}
        (compute generators)
