import Mathlib

open PowerSeries

def HardinA233176Target.normal {n : ℕ} (A : Fin 3 × Fin n → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 1) ∧
    (A p = 3 →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 2)

def HardinA233176Target.Legal {n : ℕ} (A : Fin 3 × Fin n → Fin 6) : Prop :=
  (∃ j : Fin n, j.val = 0 ∧ A (0, j) = 0) ∧
    (∀ (j : Fin n) (h : j.val + 1 < n) (r s : Fin 3),
      (r.val ≤ s.val + 1 ∧ s.val ≤ r.val + 1) →
      A (r, j) ≠ A (s, ⟨j.val + 1, h⟩) ∧
        (A (r, j)).val + (A (s, ⟨j.val + 1, h⟩)).val ≠ 5) ∧ HardinA233176Target.normal A
instance HardinA233176Target.instDecidableNormal {n : ℕ} (A : Fin 3 × Fin n → Fin 6) :
    Decidable (HardinA233176Target.normal A) :=
  inferInstanceAs (Decidable (∀ _, (_ → _) ∧ (_ → _)))
private instance HardinA233176Target.instDecidableLegal {n : ℕ} (A : Fin 3 × Fin n → Fin 6) :
    Decidable (HardinA233176Target.Legal A) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))
/-- Literal filtered count; the first-cell existential sets the empty coefficient to zero. -/
def HardinA233176Target.a (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin 3 × Fin n → Fin 6 => HardinA233176Target.Legal A)).card

def wishpool_target_prop : Prop :=
  (1 - 8 * X) * (1 - 24 * X - 256 * X ^ 2 + 1024 * X ^ 3) *
    (PowerSeries.mk fun n => (HardinA233176Target.a n : ℤ)) =
      X * (11 - 272 * X - 576 * X ^ 2 + 20992 * X ^ 3 - 53248 * X ^ 4)
