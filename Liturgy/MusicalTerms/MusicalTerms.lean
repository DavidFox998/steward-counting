/- Musical terms in superscriptions, 2026-12-13 (David order 23:00 PST).
Declaration in extract.py, fixed before counting. WLC freeze f8ca52eb…ec334.
Title = tokens before KJV marker; no marker = no superscription (116 titled).
Counts of declared tokens; instrument/tune/mode meaning is tradition, labeled.
No axiom, no sorry. -/
set_option maxRecDepth 8192
namespace MusicalTerms

def book (n : Nat) : Nat := if n ≤ 41 then 1 else if n ≤ 72 then 2 else if n ≤ 89 then 3 else if n ≤ 106 then 4 else 5

def lamnatseach : List Nat := [4, 5, 6, 8, 9, 11, 12, 13, 14, 18, 19, 20, 21, 22, 31, 36, 39, 40, 41, 42, 44, 45, 46, 47, 49, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 64, 65, 66, 67, 68, 69, 70, 75, 76, 77, 80, 81, 84, 85, 88, 109, 139, 140]
def binginoth : List Nat := [4, 6, 54, 55, 67, 76]
def nehiloth : List Nat := [5]
def gittith : List Nat := [8, 81, 84]
def sheminith : List Nat := [6, 12]
def alamoth : List Nat := [46]
def mahalath : List Nat := [53, 88]
def shoshannim : List Nat := [45, 69, 80]
def shushan_eduth : List Nat := [60]
def ayyelet_hashachar : List Nat := [22]
def yonath_elem : List Nat := [56]
def al_tashcheth : List Nat := [57, 58, 59, 75]
def muth_labben : List Nat := [9]
def yedidoth : List Nat := [45]
def leannoth : List Nat := [88]
def al_jeduthun : List Nat := [62, 77]
def mizmor : List Nat := [3, 4, 5, 6, 8, 9, 12, 13, 15, 19, 20, 21, 22, 23, 24, 29, 30, 31, 38, 39, 40, 41, 47, 48, 49, 50, 51, 62, 63, 64, 65, 66, 67, 68, 73, 75, 76, 77, 79, 80, 82, 83, 84, 85, 87, 88, 92, 98, 100, 101, 108, 109, 110, 139, 140, 141, 143]
def shir : List Nat := [30, 45, 46, 48, 65, 66, 67, 68, 75, 76, 83, 87, 88, 92, 108, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134]
def maskil : List Nat := [32, 42, 44, 45, 52, 53, 54, 55, 74, 78, 88, 89, 142]
def miktam : List Nat := [16, 56, 57, 58, 59, 60]
def shiggayon : List Nat := [7]
def tehillah : List Nat := [145]
def tefillah : List Nat := [17, 86, 90, 102, 142]
def lehazkir : List Nat := [38, 70]
def lelammed : List Nat := [60]
def hammaaloth : List Nat := [120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134]
def anyTune : List Nat := [4, 5, 6, 8, 9, 12, 22, 45, 46, 53, 54, 55, 56, 57, 58, 59, 60, 62, 67, 69, 75, 76, 77, 80, 81, 84, 88]

theorem lamnatseach_count : lamnatseach.length = 55 := by decide
theorem lamnatseach_by_book : [1,2,3,4,5].map (fun b => (lamnatseach.filter (fun n => book n == b)).length) = [19, 25, 8, 0, 3] := by decide
theorem binginoth_count : binginoth.length = 6 := by decide
theorem binginoth_by_book : [1,2,3,4,5].map (fun b => (binginoth.filter (fun n => book n == b)).length) = [2, 3, 1, 0, 0] := by decide
theorem nehiloth_count : nehiloth.length = 1 := by decide
theorem nehiloth_by_book : [1,2,3,4,5].map (fun b => (nehiloth.filter (fun n => book n == b)).length) = [1, 0, 0, 0, 0] := by decide
theorem gittith_count : gittith.length = 3 := by decide
theorem gittith_by_book : [1,2,3,4,5].map (fun b => (gittith.filter (fun n => book n == b)).length) = [1, 0, 2, 0, 0] := by decide
theorem sheminith_count : sheminith.length = 2 := by decide
theorem sheminith_by_book : [1,2,3,4,5].map (fun b => (sheminith.filter (fun n => book n == b)).length) = [2, 0, 0, 0, 0] := by decide
theorem alamoth_count : alamoth.length = 1 := by decide
theorem alamoth_by_book : [1,2,3,4,5].map (fun b => (alamoth.filter (fun n => book n == b)).length) = [0, 1, 0, 0, 0] := by decide
theorem mahalath_count : mahalath.length = 2 := by decide
theorem mahalath_by_book : [1,2,3,4,5].map (fun b => (mahalath.filter (fun n => book n == b)).length) = [0, 1, 1, 0, 0] := by decide
theorem shoshannim_count : shoshannim.length = 3 := by decide
theorem shoshannim_by_book : [1,2,3,4,5].map (fun b => (shoshannim.filter (fun n => book n == b)).length) = [0, 2, 1, 0, 0] := by decide
theorem shushan_eduth_count : shushan_eduth.length = 1 := by decide
theorem shushan_eduth_by_book : [1,2,3,4,5].map (fun b => (shushan_eduth.filter (fun n => book n == b)).length) = [0, 1, 0, 0, 0] := by decide
theorem ayyelet_hashachar_count : ayyelet_hashachar.length = 1 := by decide
theorem ayyelet_hashachar_by_book : [1,2,3,4,5].map (fun b => (ayyelet_hashachar.filter (fun n => book n == b)).length) = [1, 0, 0, 0, 0] := by decide
theorem yonath_elem_count : yonath_elem.length = 1 := by decide
theorem yonath_elem_by_book : [1,2,3,4,5].map (fun b => (yonath_elem.filter (fun n => book n == b)).length) = [0, 1, 0, 0, 0] := by decide
theorem al_tashcheth_count : al_tashcheth.length = 4 := by decide
theorem al_tashcheth_by_book : [1,2,3,4,5].map (fun b => (al_tashcheth.filter (fun n => book n == b)).length) = [0, 3, 1, 0, 0] := by decide
theorem muth_labben_count : muth_labben.length = 1 := by decide
theorem muth_labben_by_book : [1,2,3,4,5].map (fun b => (muth_labben.filter (fun n => book n == b)).length) = [1, 0, 0, 0, 0] := by decide
theorem yedidoth_count : yedidoth.length = 1 := by decide
theorem yedidoth_by_book : [1,2,3,4,5].map (fun b => (yedidoth.filter (fun n => book n == b)).length) = [0, 1, 0, 0, 0] := by decide
theorem leannoth_count : leannoth.length = 1 := by decide
theorem leannoth_by_book : [1,2,3,4,5].map (fun b => (leannoth.filter (fun n => book n == b)).length) = [0, 0, 1, 0, 0] := by decide
theorem al_jeduthun_count : al_jeduthun.length = 2 := by decide
theorem al_jeduthun_by_book : [1,2,3,4,5].map (fun b => (al_jeduthun.filter (fun n => book n == b)).length) = [0, 1, 1, 0, 0] := by decide
theorem mizmor_count : mizmor.length = 57 := by decide
theorem mizmor_by_book : [1,2,3,4,5].map (fun b => (mizmor.filter (fun n => book n == b)).length) = [22, 12, 12, 4, 7] := by decide
theorem shir_count : shir.length = 30 := by decide
theorem shir_by_book : [1,2,3,4,5].map (fun b => (shir.filter (fun n => book n == b)).length) = [1, 7, 5, 1, 16] := by decide
theorem maskil_count : maskil.length = 13 := by decide
theorem maskil_by_book : [1,2,3,4,5].map (fun b => (maskil.filter (fun n => book n == b)).length) = [1, 7, 4, 0, 1] := by decide
theorem miktam_count : miktam.length = 6 := by decide
theorem miktam_by_book : [1,2,3,4,5].map (fun b => (miktam.filter (fun n => book n == b)).length) = [1, 5, 0, 0, 0] := by decide
theorem shiggayon_count : shiggayon.length = 1 := by decide
theorem shiggayon_by_book : [1,2,3,4,5].map (fun b => (shiggayon.filter (fun n => book n == b)).length) = [1, 0, 0, 0, 0] := by decide
theorem tehillah_count : tehillah.length = 1 := by decide
theorem tehillah_by_book : [1,2,3,4,5].map (fun b => (tehillah.filter (fun n => book n == b)).length) = [0, 0, 0, 0, 1] := by decide
theorem tefillah_count : tefillah.length = 5 := by decide
theorem tefillah_by_book : [1,2,3,4,5].map (fun b => (tefillah.filter (fun n => book n == b)).length) = [1, 0, 1, 2, 1] := by decide
theorem lehazkir_count : lehazkir.length = 2 := by decide
theorem lehazkir_by_book : [1,2,3,4,5].map (fun b => (lehazkir.filter (fun n => book n == b)).length) = [1, 1, 0, 0, 0] := by decide
theorem lelammed_count : lelammed.length = 1 := by decide
theorem lelammed_by_book : [1,2,3,4,5].map (fun b => (lelammed.filter (fun n => book n == b)).length) = [0, 1, 0, 0, 0] := by decide
theorem hammaaloth_count : hammaaloth.length = 15 := by decide
theorem hammaaloth_by_book : [1,2,3,4,5].map (fun b => (hammaaloth.filter (fun n => book n == b)).length) = [0, 0, 0, 0, 15] := by decide
def masks : List Nat := [0, 0, 2, 67, 67, 67, 0, 67, 67, 0, 1, 67, 3, 1, 2, 16, 32, 1, 3, 3, 3, 67, 2, 2, 0, 0, 0, 0, 2, 6, 3, 8, 0, 0, 0, 1, 0, 2, 3, 3, 3, 9, 0, 9, 77, 69, 3, 6, 3, 2, 3, 9, 73, 73, 73, 81, 81, 81, 81, 81, 1, 67, 2, 3, 7, 7, 71, 7, 65, 1, 0, 0, 2, 8, 71, 71, 67, 8, 2, 67, 65, 2, 6, 67, 3, 32, 6, 79, 8, 32, 0, 6, 0, 0, 0, 0, 0, 2, 0, 2, 2, 32, 0, 0, 0, 0, 0, 6, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 0, 0, 0, 0, 3, 3, 2, 40, 2, 0, 0, 0, 0, 0, 0, 0]  -- bits lam,mizmor,shir,maskil,miktam,tefillah,anyTune

theorem masks_length : masks.length = 150 := by decide
theorem lamnatseach_55 : lamnatseach.length = 55 := by decide
theorem lamnatseach_bookIV_zero : (lamnatseach.filter (fun n => book n == 4)).length = 0 := by decide
theorem any_tune_count : anyTune.length = 27 := by decide
theorem tune_subset_lamnatseach : (masks.filter (fun m => m / 64 % 2 == 1 && m % 2 == 0)).length = 0 := by decide
theorem lamnatseach_without_tune : (masks.filter (fun m => m % 2 == 1 && m / 64 % 2 == 0)).length = 28 := by decide
theorem lam_x_mizmor : (masks.filter (fun m => m % 2 == 1 && m / 2 % 2 == 1)).length = 34 := by decide
theorem lam_x_shir : (masks.filter (fun m => m % 2 == 1 && m / 4 % 2 == 1)).length = 9 := by decide
theorem lam_x_maskil : (masks.filter (fun m => m % 2 == 1 && m / 8 % 2 == 1)).length = 8 := by decide
theorem lam_x_miktam : (masks.filter (fun m => m % 2 == 1 && m / 16 % 2 == 1)).length = 5 := by decide
theorem lam_x_tefillah : (masks.filter (fun m => m % 2 == 1 && m / 32 % 2 == 1)).length = 0 := by decide
theorem hammaaloth_15 : hammaaloth.length = 15 := by decide
end MusicalTerms
#print axioms MusicalTerms.lamnatseach_55
#print axioms MusicalTerms.tune_subset_lamnatseach
