import Mathlib

/-- Odd primes satisfying McKean's divisibility and coprimality conditions. -/
def McKeanTodaPrimes.todaPrimes (n : ℕ) : Finset ℕ :=
  (Finset.range (4 * n + 2)).filter fun p =>
    p.Prime ∧ Odd p ∧ p - 1 ∣ 4 * n ∧ Nat.Coprime p (4 * n / (p - 1))

def McKeanTodaPrimes.t (n : ℕ) : ℕ := (McKeanTodaPrimes.todaPrimes n).card

def McKeanTodaPrimes.bernDen (k : ℕ) : ℕ := (bernoulli k).den

/-- In part (i), no smaller positive even index has the denominator at 4a. -/
def McKeanTodaPrimes.clauseI : Prop := ∀ a m : ℕ, 0 < a → 0 < m →
  (∀ k, 0 < k → Even k → k < 4 * a →
    McKeanTodaPrimes.bernDen k ≠ McKeanTodaPrimes.bernDen (4 * a)) →
  McKeanTodaPrimes.bernDen (4 * a * m) = McKeanTodaPrimes.bernDen (4 * a) →
  McKeanTodaPrimes.todaPrimes (a * m) = McKeanTodaPrimes.todaPrimes a

def McKeanTodaPrimes.clauseII : Prop := ∀ a m : ℕ, 0 < a → 0 < m →
  McKeanTodaPrimes.bernDen (4 * a * m) ≠ McKeanTodaPrimes.bernDen (4 * a) →
  McKeanTodaPrimes.t a ≤ McKeanTodaPrimes.t (a * m)

/-- Conjecture 5.6 in Stephen McKean's Toda primes, both parts. -/
def wishpool_target_prop : Prop :=
  McKeanTodaPrimes.clauseI ∧ McKeanTodaPrimes.clauseII
