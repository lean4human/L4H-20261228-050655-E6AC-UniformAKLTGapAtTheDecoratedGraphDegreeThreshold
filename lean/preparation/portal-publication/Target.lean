import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open scoped Classical

abbrev DecoratedSite (m e n : ℕ) := Fin m ⊕ (Fin e × Fin n)

def baseValence {m e : ℕ} (a b : Fin e → Fin m) (v : Fin m) : ℕ :=
  (Finset.univ.filter fun i => a i = v ∨ b i = v).card

def siteValence {m e n : ℕ} (a b : Fin e → Fin m) : DecoratedSite m e n → ℕ :=
  Sum.elim (baseValence a b) (fun _ => 2)

def bondLeft {m e n : ℕ} (a : Fin e → Fin m) (i : Fin e) :
    Fin (n + 1) → DecoratedSite m e n :=
  Fin.cases (.inl (a i)) (fun j => .inr (i, j))

def bondRight {m e n : ℕ} (b : Fin e → Fin m) (i : Fin e) :
    Fin (n + 1) → DecoratedSite m e n :=
  Fin.lastCases (.inl (b i)) (fun j => .inr (i, j))

abbrev SpinWord (n : ℕ) {m e : ℕ} (a b : Fin e → Fin m) :=
  (v : DecoratedSite m e n) → Fin (siteValence a b v + 1)

noncomputable def splitCoefficient (r s p q : ℕ) : ℂ :=
  (Nat.choose r p : ℂ) * Nat.choose s q / Nat.choose (r + s) (p + q)

noncomputable def topSpinEntry {m e n : ℕ} (a b : Fin e → Fin m)
    (u v : DecoratedSite m e n) (x y : SpinWord n a b) : ℂ :=
  if (∀ w, w ≠ u → w ≠ v → x w = y w) ∧
      (x u).val + (x v).val = (y u).val + (y v).val then
    splitCoefficient (siteValence a b u) (siteValence a b v) (x u).val (x v).val
  else 0

noncomputable def decoratedEntry {m e n : ℕ} (a b : Fin e → Fin m)
    (x y : SpinWord n a b) : ℂ :=
  ∑ i : Fin e, ∑ j : Fin (n + 1),
    topSpinEntry a b (bondLeft a i j) (bondRight b i j) x y

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ δ : ℝ, 0 < δ ∧
    ∀ (m e : ℕ) (a b : Fin e → Fin m), 0 < e →
      (∀ i, a i < b i) → Function.Injective (fun i => (a i, b i)) →
      (∀ v, baseValence a b v ≤ 3 ^ (n + 1)) →
      ∀ (E : ℝ) (ψ : SpinWord n a b → ℂ), 0 < E → ψ ≠ 0 →
        (∀ x, (∑ y, decoratedEntry a b x y * ψ y) = (E : ℂ) * ψ x) → δ ≤ E
