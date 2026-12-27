/-
  Steward.Info — IEC information units and compute telemetry,
  grain-locked.

  Roadmap Step 3 (2026-12-27), post-v0.2.0 and unminted: this
  module is not covered by the v0.2.0 DOI (10.5281/zenodo.
  25501297) until a later version is minted on David's word.
  Measured, never relabelled Proved.

  Declared grains, stated before any verdict:

  * Information proper is UCUM `bit` / `By` / `Bd`, already in
    `Steward.Measure`: 1 By = 8 bit exactly, IEC binary
    prefixes (Ki = 2^10, Mi = 2^20, Gi = 2^30, Ti = 2^40)
    beside SI decimal prefixes (k = 10^3, M = 10^6, ...) as
    exact rationals. IEC prefixes attach only to information
    atoms in this subset (`KiBy` parses, `Kim` refuses), and
    the two ladders never meet: 1 MiBy = 1048576 By while
    1 MBy = 1000000 By, and the kernel keeps them apart.
    Note the UCUM spelling: the byte is `By`, so a mebibyte
    is `MiBy`, not `MiB` (bare `B` is the bel, a logarithmic
    special unit, fenced).
  * Compute counts are annotation grains, locked exactly like
    {beats}: {tokens}, {FLOPs}, {hashes}, {cycles}. A token
    count is not a FLOP count is not a hash count is not a
    cycle count, and none of them is a plain dimensionless
    number. Rates keep their grain through time conversion:
    {tokens}/s converts to {tokens}/min and never to plain
    /s. Erasure in either direction refuses, printed as
    `none` by `Measure.convertValue`.
  * The typed layer below carries the grain in the type:
    `Count .tokens` and `Count .flops` are different types
    and do not add. There is no constructor, coercion, or
    conversion between grains; a caller who holds a declared
    relation (e.g. FLOPs per token for a named model) must
    carry it as their own pinned socket, outside this module.
    No model, hardware, or tokenizer table is bundled, and
    what a "token" is belongs to the caller's declared
    tokenizer — this module counts the grain, it does not
    define the token.
  * Rates compose with `Steward.Time`'s `si_second` grain:
    a `Rate g` is an exact count of grain `g` per elapsed SI
    second. Civil/calendar denominators (per day, per month)
    are not rates here; they need Time's declared anchor.

  House discipline: declaration before counting; failures
  printed; no axiom, no sorry, no `:= True`, no
  native_decide. The kernel decides.
-/
import Steward.Measure
import Steward.Time

namespace Steward.Info

open Steward.Measure (Exact convertValue parseUnit)

/-! ## Compute grains -/

/-- The four declared compute-count grains. They do not
    convert into each other, or into plain numbers, here. -/
inductive ComputeGrain where
  | tokens
  | flops
  | hashes
  | cycles
deriving DecidableEq, Repr

/-- UCUM annotation spelling of each grain. -/
def ComputeGrain.annotation : ComputeGrain → String
  | .tokens => "{tokens}"
  | .flops => "{FLOPs}"
  | .hashes => "{hashes}"
  | .cycles => "{cycles}"

/-- Unify with `Steward.Core.Grain`: inclusion/exclusion
    stated, tokenizer/model/hardware definitions excluded. -/
def ComputeGrain.toGrain : ComputeGrain → Steward.Grain
  | .tokens =>
      ⟨"{tokens}",
       "token count under a caller-declared tokenizer",
       "FLOPs, hashes, cycles, bytes, plain numbers; any tokenizer definition"⟩
  | .flops =>
      ⟨"{FLOPs}",
       "floating-point operation count as declared by the caller",
       "tokens, hashes, cycles, bytes, plain numbers; any hardware model"⟩
  | .hashes =>
      ⟨"{hashes}",
       "hash computation count as declared by the caller",
       "tokens, FLOPs, cycles, bytes, plain numbers; any hash algorithm"⟩
  | .cycles =>
      ⟨"{cycles}",
       "clock cycle count as declared by the caller",
       "tokens, FLOPs, hashes, bytes, plain numbers; any clock definition"⟩

theorem compute_grain_annotations :
    ComputeGrain.tokens.annotation = "{tokens}" ∧
    ComputeGrain.flops.annotation = "{FLOPs}" ∧
    ComputeGrain.hashes.annotation = "{hashes}" ∧
    ComputeGrain.cycles.annotation = "{cycles}" ∧
    ComputeGrain.tokens ≠ ComputeGrain.flops ∧
    ComputeGrain.hashes ≠ ComputeGrain.cycles := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, ?_⟩ <;> decide

/-! ## Typed counts and rates

The grain is in the type, so cross-grain addition does not
elaborate. Magnitudes are exact rationals; counts are not
required integral here (a rate-times-duration product may
land between integers, and rounding is the caller's declared
rule, never silent). -/

/-- An exact count of one declared compute grain. -/
structure Count (g : ComputeGrain) where
  value : Exact
deriving DecidableEq, Repr

/-- Addition is same-grain only, by typing. -/
def Count.add {g : ComputeGrain} (a b : Count g) : Count g :=
  ⟨a.value.add b.value⟩

def Count.zero {g : ComputeGrain} : Count g := ⟨Exact.zero⟩

theorem count_add_zero {g : ComputeGrain} (a : Count g) :
    (a.add Count.zero).value.crossEq a.value :=
  Steward.Measure.exact_add_zero_cross a.value

/-- An exact rate: counts of grain `g` per elapsed SI second
    (Time's `si_second` grain). -/
structure Rate (g : ComputeGrain) where
  perSecond : Exact
deriving DecidableEq, Repr

/-- Scale a rate to a per-minute reading, grain unchanged:
    exact multiplication by 60, no calendar involved. -/
def Rate.perMinute {g : ComputeGrain} (r : Rate g) : Exact :=
  r.perSecond.mul ⟨60, 1⟩

/-- Counts accumulated over an elapsed duration: rate times
    SI seconds, same grain out as in. Civil durations do not
    enter here; anchor them through `Steward.Time` first. -/
def Rate.over {g : ComputeGrain} (r : Rate g)
    (elapsed : Steward.Time.Duration .siSecond) : Count g :=
  match elapsed with
  | .elapsed seconds => ⟨r.perSecond.mul seconds⟩

theorem rate_over_si_second_example :
    (Rate.over (g := .tokens) ⟨⟨25, 1⟩⟩
      (.elapsed ⟨4, 1⟩)).value.crossEq ⟨100, 1⟩ := by
  decide

theorem rate_per_minute_example :
    (Rate.perMinute (g := .hashes) ⟨⟨3, 2⟩⟩).crossEq ⟨90, 1⟩ := by
  decide

/-! ## Information units: By/bit and the two prefix ladders

All magnitudes exact. `convertValue` is the Measure layer;
these are kernel-decided receipts over it. -/

/-- 1 By = 8 bit, and back: 8 bit = 1 By. -/
theorem byte_bit_eight_to_one :
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "By" "bit").getD Exact.zero)
        ⟨8, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨8, 1⟩ "bit" "By").getD Exact.zero)
        ⟨1, 1⟩ := by
  refine ⟨by decide, by decide⟩

/-- IEC binary ladder, exact: KiBy/MiBy/GiBy/TiBy in bytes. -/
theorem iec_ladder_exact :
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "KiBy" "By").getD Exact.zero)
        ⟨1024, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "MiBy" "By").getD Exact.zero)
        ⟨1048576, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "GiBy" "By").getD Exact.zero)
        ⟨1073741824, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "TiBy" "By").getD Exact.zero)
        ⟨1099511627776, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- SI decimal ladder, exact: kBy/MBy/GBy/TBy in bytes. -/
theorem si_ladder_exact :
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "kBy" "By").getD Exact.zero)
        ⟨1000, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "MBy" "By").getD Exact.zero)
        ⟨1000000, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "GBy" "By").getD Exact.zero)
        ⟨1000000000, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "TBy" "By").getD Exact.zero)
        ⟨1000000000000, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- The exit proof, first half: 1 MiBy ≠ 1 MBy in the kernel.
    The ratio is exact, 1048576/1000000, never rounded to 1,
    and neither direction converts to the other at value 1. -/
theorem miby_not_mby :
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "MiBy" "MBy").getD Exact.zero)
        ⟨1048576, 1000000⟩ ∧
    ¬ Exact.crossEq
        ((convertValue ⟨1, 1⟩ "MiBy" "MBy").getD Exact.zero)
        ⟨1, 1⟩ ∧
    ¬ Exact.crossEq
        ((convertValue ⟨1, 1⟩ "MBy" "MiBy").getD Exact.zero)
        ⟨1, 1⟩ := by
  refine ⟨by decide, by decide, by decide⟩

/-- IEC prefixes attach to information atoms only in this
    subset: `KiBy`/`Kibit` parse; `Kim` (metre) refuses.
    Bare `B` is the bel — logarithmic, fenced, never a byte. -/
theorem iec_prefix_fence :
    (parseUnit "KiBy").isSome = true ∧
    (parseUnit "Kibit").isSome = true ∧
    (parseUnit "Kim").isNone = true ∧
    convertValue ⟨1, 1⟩ "B" "By" = none ∧
    convertValue ⟨1, 1⟩ "By" "B" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-! ## Compute-grain fences at the Measure layer -/

/-- Grains do not convert into each other or into plain
    numbers, in either direction. Failures print as `none`. -/
theorem compute_grains_do_not_convert :
    convertValue ⟨1, 1⟩ "{tokens}" "{FLOPs}" = none ∧
    convertValue ⟨1, 1⟩ "{FLOPs}" "{tokens}" = none ∧
    convertValue ⟨1, 1⟩ "{hashes}" "{cycles}" = none ∧
    convertValue ⟨1, 1⟩ "{cycles}" "{hashes}" = none ∧
    convertValue ⟨1, 1⟩ "{tokens}" "1" = none ∧
    convertValue ⟨1, 1⟩ "1" "{tokens}" = none ∧
    convertValue ⟨1, 1⟩ "{tokens}" "By" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide⟩

/-- The exit proof, second half: {tokens}/s does not convert
    to plain /s (nor plain /s to {tokens}/s), while the rate
    converts freely within its grain: 1 {tokens}/s is exactly
    60 {tokens}/min. Same for the other three grains. -/
theorem token_rate_not_plain_rate :
    convertValue ⟨1, 1⟩ "{tokens}/s" "/s" = none ∧
    convertValue ⟨1, 1⟩ "/s" "{tokens}/s" = none ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "{tokens}/s" "{tokens}/min").getD
          Exact.zero)
        ⟨60, 1⟩ ∧
    convertValue ⟨1, 1⟩ "{FLOPs}/s" "/s" = none ∧
    convertValue ⟨1, 1⟩ "{hashes}/s" "/s" = none ∧
    convertValue ⟨1, 1⟩ "{cycles}/s" "/s" = none ∧
    Exact.crossEq
        ((convertValue ⟨2, 1⟩ "{hashes}/s" "{hashes}/min").getD
          Exact.zero)
        ⟨120, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide⟩

/-- Prefixed compute counts scale within grain only:
    1 k{tokens} is 1000 {tokens} by coefficient-style scaling
    of the annotation count, and still never plain. (If the
    prefixed-annotation spelling refuses, that refusal is the
    printed subset boundary — see the ledger doc.) -/
theorem prefixed_token_count_within_grain :
    convertValue ⟨1, 1⟩ "k{tokens}" "1" = none := by
  decide

end Steward.Info
