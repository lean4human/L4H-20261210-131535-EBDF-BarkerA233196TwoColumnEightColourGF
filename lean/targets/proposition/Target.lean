import Mathlib

abbrev Hardin233196.Seen := Bool × Bool × Bool

abbrev Hardin233196.WidthRow (k : ℕ) := Fin k → Fin 8

def Hardin233196.prior {k : ℕ} {n : ℕ} (f : Fin n → Hardin233196.WidthRow k)
    (i : Fin n) (j : Fin k) (d : Fin 8) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ f r k = d

instance Hardin233196.instDecidablePrior {k : ℕ} {n : ℕ} (f : Fin n → Hardin233196.WidthRow k)
    (i : Fin n) (j : Fin k) (d : Fin 8) :
    Decidable (Hardin233196.prior f i j d) := inferInstanceAs (Decidable (∃ _ _, _ ∧ _))

def Hardin233196.widthNormal {k : ℕ} {n : ℕ} (s : Hardin233196.Seen) (f : Fin n → Hardin233196.WidthRow k) : Prop :=
  ∀ i j, ((f i j = 2 ∨ f i j = 3 ∨ f i j = 4 ∨ f i j = 5 ∨ f i j = 6) →
    s.1 = true ∨ Hardin233196.prior f i j 1) ∧
    ((f i j = 3 ∨ f i j = 4 ∨ f i j = 5) → s.2.1 = true ∨ Hardin233196.prior f i j 2) ∧
    (f i j = 4 → s.2.2 = true ∨ Hardin233196.prior f i j 3)

instance Hardin233196.widthInstDecidableNormal {k : ℕ} {n : ℕ} (s : Hardin233196.Seen) (f : Fin n → Hardin233196.WidthRow k) :
    Decidable (Hardin233196.widthNormal s f) :=
  inferInstanceAs (Decidable (∀ _ _, (_ → _) ∧ (_ → _) ∧ (_ → _)))

abbrev Hardin233196.Row := Fin 2 → Fin 8

def Hardin233196.rowLegal (c : Hardin233196.Row) : Prop := c 0 ≠ c 1 ∧ (c 0).val + (c 1).val ≠ 7

def Hardin233196.bonds (c d : Hardin233196.Row) : Prop :=
  (∀ j : Fin 2, c j ≠ d j ∧ (c j).val + (d j).val ≠ 7) ∧
    (c 1 ≠ d 0 ∧ (c 1).val + (d 0).val ≠ 7)

private instance Hardin233196.instDecidableRowLegal (c : Hardin233196.Row) : Decidable (Hardin233196.rowLegal c) :=
  inferInstanceAs (Decidable (_ ∧ _))
private instance Hardin233196.instDecidableBonds (c d : Hardin233196.Row) : Decidable (Hardin233196.bonds c d) :=
  inferInstanceAs (Decidable ((∀ _, _ ∧ _) ∧ (_ ∧ _)))

def Hardin233196.Legal {n : ℕ} (A : Fin n × Fin 2 → Fin 8) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
    (∀ i, Hardin233196.rowLegal (fun j => A (i, j))) ∧
    (∀ (i : Fin n) (h : i.val + 1 < n), Hardin233196.bonds (fun j => A (i, j))
      (fun j => A (⟨i.val + 1, h⟩, j))) ∧
    Hardin233196.widthNormal (false, false, false) (fun i j => A (i, j))

private instance Hardin233196.instDecidableLegal {n : ℕ} (A : Fin n × Fin 2 → Fin 8) :
    Decidable (Hardin233196.Legal A) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

def Hardin233196.a (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin n × Fin 2 → Fin 8 => Hardin233196.Legal A)).card

open PowerSeries in
def wishpool_target_prop : Prop :=
  (1 - 4 * X) * (1 - 16 * X) * (PowerSeries.mk fun n => (Hardin233196.a n : ℤ)) =
    X * (1 - 17 * X + 40 * X ^ 2)
