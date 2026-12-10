import Mathlib

abbrev DelabyVertex (k : ℕ) := Option (ZMod 3 × Fin k)

def delabyProper {k : ℕ} (c : Fin k → ZMod 3) : Prop :=
  ∀ j l : Fin k, l.val = j.val + 1 → c j ≠ c l

def delabyParent {k : ℕ} (arm : ZMod 3) (j : Fin k) : DelabyVertex k :=
  if j.val = 0 then none
  else some (arm, ⟨j.val - 1, Nat.lt_of_le_of_lt (Nat.sub_le j.val 1) j.isLt⟩)

/-- At depth j the edge of the chosen colour lies on arm colour minus c j. -/
def delabyColourInvolution {k : ℕ} (c : Fin k → ZMod 3) (colour : ZMod 3) :
    Equiv.Perm (DelabyVertex k) :=
  (List.finRange k).foldl (fun p j =>
    let arm := colour - c j
    p * Equiv.swap (delabyParent arm j) (some (arm, j))) 1

def delabyColourGroup {k : ℕ} (c : Fin k → ZMod 3) :
    Subgroup (Equiv.Perm (DelabyVertex k)) :=
  Subgroup.closure (Set.range (delabyColourInvolution c))

/-- For k = 4, the orbit of the word 0121 under relabelling the colours. -/
def delabyDegreeThirteenColouring {k : ℕ} (c : Fin k → ZMod 3) : Prop :=
  ∃ e : Equiv.Perm (ZMod 3), ∀ j : Fin k,
    c j = e (if j.val = 0 then 0 else if j.val = 2 then 2 else 1)

abbrev DelabyPSL (d q : ℕ) :=
  Matrix.SpecialLinearGroup (Fin d) (ZMod q) ⧸
    Subgroup.center (Matrix.SpecialLinearGroup (Fin d) (ZMod q))

/-- Delaby's Conjecture 7.2 for all positive arm lengths and proper colour words. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (c : Fin k → ZMod 3), 0 < k → delabyProper c →
    let G := delabyColourGroup c
    let exceptional13 : Prop := k = 4 ∧ delabyDegreeThirteenColouring c
    (k = 2 → Nonempty (↥G ≃* DelabyPSL 2 7)) ∧
      (exceptional13 → Nonempty (↥G ≃* DelabyPSL 3 3)) ∧
      (k ≠ 2 → ¬ exceptional13 → G = alternatingGroup (DelabyVertex k) ∨ G = ⊤)
