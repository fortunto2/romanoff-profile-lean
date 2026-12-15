module

public import Mathlib

@[expose] public section

namespace RomanoffProfile

-- Match Link's module boundary so the numeral 2 gets its own auxiliary proof.
open Classical in
/-- Base survivors: exponent classes `r mod T` with `b - 2^r` a unit modulo `Mb`. -/
noncomputable def baseR (Mb T : ℕ) [NeZero T] (b : ZMod Mb) : Finset (ZMod T) :=
  Finset.univ.filter fun r : ZMod T => IsUnit (b - 2 ^ r.val)

end RomanoffProfile
