/-
  Steward.KSeries — kernel registry data package.

  Registry only: no held corpus text is included. K7/K8/K12/K13
  remain license-held and are encoded not publishable.
-/
import Steward.Corpus

namespace Steward.KSeries

inductive Status where
  | minted
  | heldLicense
deriving DecidableEq, Repr

structure KernelRow where
  id : String
  title : String
  doi : String
  status : Status
  note : String
deriving Repr

def kernels : List KernelRow := [
  ⟨"K1", "Scripture (Tanakh/NT/Qur'an, 37,376 verses)",
    "10.5281/zenodo.25025984", .minted, "Qur'an inside K1"⟩,
  ⟨"K2", "Lite positional index", "10.5281/zenodo.25030790",
    .minted, ""⟩,
  ⟨"K3", "General Writing", "10.5281/zenodo.25034324",
    .minted, ""⟩,
  ⟨"K4", "Aramaic", "10.5281/zenodo.25149642", .minted,
    "Peshitta via ETCBC, MIT"⟩,
  ⟨"K5", "Ge'ez", "10.5281/zenodo.25146003", .minted, ""⟩,
  ⟨"K6", "Coptic", "10.5281/zenodo.25145747", .minted, ""⟩,
  ⟨"K7", "Slavonic Psalter", "", .heldLicense,
    "titlo ruling Talitha's; both countings, neither canonical"⟩,
  ⟨"K8", "Pali", "", .heldLicense, "license hold"⟩,
  ⟨"K9", "Sanskrit", "10.5281/zenodo.25148151", .minted, ""⟩,
  ⟨"K10", "Esperanto", "10.5281/zenodo.25147374", .minted, ""⟩,
  ⟨"K11", "Toki Pona", "10.5281/zenodo.25147769", .minted, ""⟩,
  ⟨"K12", "Armenian", "", .heldLicense,
    "98.49% measured; publisher permission before minting"⟩,
  ⟨"K13", "Chinese", "", .heldLicense,
    "95.99% measured; CUV terms to confirm"⟩,
  ⟨"K14", "Cuneiform", "", .heldLicense,
    "Oracc CC0 vs ETCSL CC BY-NC-SA; freeze gate Talitha's"⟩
]

def minted : List KernelRow :=
  kernels.filter (fun k => k.status = .minted)

def held : List KernelRow :=
  kernels.filter (fun k => k.status = .heldLicense)

theorem kernel_count : kernels.length = 14 := by decide
theorem minted_count : minted.length = 9 := by decide
theorem held_count : held.length = 5 := by decide

theorem held_have_no_doi :
    held.all (fun k => k.doi.isEmpty) = true := by decide

theorem minted_have_doi :
    minted.all (fun k => !k.doi.isEmpty) = true := by decide

/-- Held kernels are not publishable releases. -/
def publishable (k : KernelRow) : Bool :=
  k.status = .minted && !k.doi.isEmpty

theorem held_not_publishable :
    held.all (fun k => !publishable k) = true := by decide

end Steward.KSeries
