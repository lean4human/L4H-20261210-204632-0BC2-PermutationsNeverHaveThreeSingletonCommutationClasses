import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : Nat), 1 ≤ n →
    ∀ (σ : Equiv.Perm (Fin (n + 1))),
      let adjacentSwap (k : Nat) : Equiv.Perm (Fin (n + 1)) :=
        Equiv.swap (Fin.ofNat (n + 1) (k - 1)) (Fin.ofNat (n + 1) k)
      let wordProduct (w : List Nat) : Equiv.Perm (Fin (n + 1)) :=
        (w.map adjacentSwap).prod
      let validWord (w : List Nat) : Prop :=
        ∀ k ∈ w, 1 ≤ k ∧ k ≤ n
      let reducedWord (w : List Nat) : Prop :=
        validWord w ∧
          ∀ (v : List Nat), validWord v → wordProduct v = wordProduct w →
            w.length ≤ v.length
      let ReducedWords : Type :=
        {w : List Nat // reducedWord w ∧ wordProduct w = σ}
      let commutationStep (u v : ReducedWords) : Prop :=
        ∃ (p q : List Nat) (i j : Nat),
          u.val = p ++ i :: j :: q ∧ v.val = p ++ j :: i :: q ∧
            (i + 1 < j ∨ j + 1 < i)
      let CommutationClasses : Type := Quot commutationStep
      let SingletonClasses : Type :=
        {c : CommutationClasses //
          Nat.card {w : ReducedWords // Quot.mk commutationStep w = c} = 1}
      Nat.card SingletonClasses ∈ ({0, 1, 2, 4} : Finset Nat)
