import Mathlib

def wishpool_target_prop : Prop :=
  let factor := fun (d : ℕ) (w : ℕ → Fin d) (start n : ℕ) =>
    List.ofFn (fun j : Fin n => w (start + j.val))
  let isPalindromeClosure := fun (d : ℕ) (w v : List (Fin d)) =>
    v.reverse = v ∧ v.take w.length = w ∧
      ∀ p : List (Fin d), p.reverse = p → p.take w.length = w → v.length ≤ p.length
  let episturmian := fun (d : ℕ) (delta t : ℕ → Fin d) =>
    ∃ (central : ℕ → List (Fin d)) (standard : ℕ → Fin d),
      central 0 = [] ∧
      (∀ k : ℕ, isPalindromeClosure d (central k ++ [delta k]) (central (k + 1))) ∧
      (∀ k : ℕ, factor d standard 0 (central k).length = central k) ∧
      (∀ w : List (Fin d),
        (∃ i : ℕ, factor d t i w.length = w) ↔
        (∃ i : ℕ, factor d standard i w.length = w))
  let morphism := fun (d : ℕ) (a : Fin d) (w : List (Fin d)) =>
    w.flatMap (fun x => if x = a then [a] else [a, x])
  let isInitialNonrepetitiveComplexity := fun (d : ℕ) (t : ℕ → Fin d) (n m : ℕ) =>
    (∀ i j : ℕ, i < j → j < m → factor d t i n ≠ factor d t j n) ∧
    (∃ i : ℕ, i < m ∧ factor d t i n = factor d t m n)
  ∃ evaluate : (d : ℕ) → ℕ → List (Fin d × Bool) → Option ℕ,
    ∀ (d : ℕ) (delta t : ℕ → Fin d) (bits : ℕ → Bool) (tails : ℕ → ℕ → Fin d),
      (¬ ∃ N p : ℕ, 0 < p ∧ ∀ j : ℕ, N ≤ j → t (j + p) = t j) →
      tails 0 = t →
      (∀ k : ℕ, episturmian d (fun j => delta (k + j)) (tails k)) →
      (∀ k : ℕ, (bits k = true ↔ tails k 0 ≠ delta k)) →
      (∀ k r : ℕ,
        factor d (tails k) 0 r =
          ((morphism d (delta k) (factor d (tails (k + 1)) 0 (r + 1))).drop
            (if bits k = true then 1 else 0)).take r) →
      ∀ n : ℕ, 0 < n →
        let data := fun k : ℕ => List.ofFn (fun j : Fin k => (delta j.val, bits j.val))
        (∃ k m : ℕ, evaluate d n (data k) = some m) ∧
        (∀ m : ℕ, (∃ k : ℕ, evaluate d n (data k) = some m) ↔
          isInitialNonrepetitiveComplexity d t n m)
