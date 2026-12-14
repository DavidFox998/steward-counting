/-
Daily / festival assignments — declaration before counting (2026-12-13, David order).
TRADITION, LABELED: the assignments below are received liturgical tradition, declared
as lists. They are NOT proved use. Theorems are only about where the declared lists
fall against structure already proved in this series: five books and collections
(Liturgy b7eb11de), primary attribution (Superscriptions), contrafactum census
classes (e064f117), royal/enthronement declared lists (Liturgy).
Declared tradition:
  Daily psalms of the week (Mishnah Tamid 7:4 tradition), Sunday..Saturday:
    24, 48, 82, 94, 81, 93, 92  (92 = Sabbath).
  Festival Hallel: 113-118. Great Hallel: 136.
  Songs of Ascents 120-134 (pilgrim/festival tradition).
  Festival set := Hallel ++ [136] ++ Ascents.
Attribution codes (Superscriptions build, WLC freeze f8ca52eb...ec334):
  1 David 2 Asaph 3 Korah 4 Jeduthun 5 Solomon 6 Moses 7 Ethan
  8 genre-only/no attribution 9 untitled.
Prover limit: placement of declared traditional lists in declared extracted data;
no theorem here proves historical performance, date, or authorship.
No axiom, no sorry. The kernel decides.
-/
set_option maxRecDepth 10000
namespace Assignments

def daily : List Nat := [24, 48, 82, 94, 81, 93, 92]
def hallel : List Nat := [113, 114, 115, 116, 117, 118]
def greatHallel : List Nat := [136]
def ascents : List Nat := [120,121,122,123,124,125,126,127,128,129,130,131,132,133,134]
def festival : List Nat := hallel ++ greatHallel ++ ascents
def books : List (Nat × Nat) := [(1,41),(42,72),(73,89),(90,106),(107,150)]
def royal : List Nat := [2,18,20,21,45,72,89,101,110,132,144]
def enthronement : List Nat := [47,93,96,97,98,99]
def censusClasses : List (List Nat) :=
  [[5,64],[14,53],[17,63,70],[18,144],[24,62,95,111],[28,109],[30,76],[31,71],
   [33,67],[36,68],[46,82],[51,69],[60,108],[65,72],[74,116],[77,86],[78,90],
   [98,118],[100,131,142],[117,127]]
def primaryAttr : List Nat := [9, 9, 1, 1, 1, 1, 1, 1, 1, 9, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 9, 1, 1, 1, 1, 1, 4, 1, 1, 3, 9, 3, 3, 3, 3, 3, 3, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 8, 8, 1, 1, 1, 9, 5, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 1, 3, 3, 7, 6, 9, 8, 9, 9, 9, 8, 9, 8, 9, 8, 1, 8, 1, 9, 9, 8, 9, 1, 1, 1, 8, 8, 8, 9, 9, 9, 8, 9, 9, 8, 8, 1, 8, 1, 8, 8, 5, 8, 8, 8, 1, 1, 1, 8, 8, 9, 9, 1, 1, 1, 1, 1, 1, 1, 1, 8, 8, 8, 8, 8]

def bookOf (n : Nat) : Nat :=
  if n ≤ 41 then 1 else if n ≤ 72 then 2 else if n ≤ 89 then 3
  else if n ≤ 106 then 4 else 5
def attrOf (n : Nat) : Nat := primaryAttr.getD (n - 1) 0
def byBook (s : List Nat) : List Nat :=
  [1,2,3,4,5].map (fun b => (s.filter (fun n => bookOf n == b)).length)
def inter (s t : List Nat) : List Nat := s.filter (fun n => t.contains n)
def inCensus (s : List Nat) : List Nat :=
  s.filter (fun n => censusClasses.any (·.contains n))
def countAttr (s : List Nat) (c : Nat) : Nat :=
  (s.filter (fun n => attrOf n == c)).length

-- Daily week: seven distinct, Sabbath last, week order is not psalm order.
theorem daily_count : daily.length = 7 ∧ daily.Nodup := by decide
theorem daily_sabbath_last : daily.getLast? = some 92 := by decide
theorem daily_week_order_descents :
    daily[3]! = 94 ∧ daily[4]! = 81 ∧ daily[5]! = 93 ∧ daily[6]! = 92 := by decide
-- Daily draws Books I-IV, none from Book V: [1,1,2,3,0].
theorem daily_by_book : byBook daily = [1,1,2,3,0] := by decide
-- Daily attribution in week order: David, Korah, Asaph, untitled, Asaph, untitled, genre-only.
theorem daily_attribution : daily.map attrOf = [1,3,2,9,2,9,8] := by decide
theorem daily_elohistic_members :
    daily.filter (fun n => 42 ≤ n ∧ n ≤ 83) = [48,82,81] := by decide
theorem daily_vs_declared_sets :
    inter daily enthronement = [93] ∧ inter daily royal = [] := by decide
theorem daily_in_census : inCensus daily = [24,82] := by decide

-- Festival set: 22 distinct, wholly in Book V, disjoint from the daily week.
theorem festival_count : festival.length = 22 ∧ festival.Nodup := by decide
theorem festival_by_book : byBook festival = [0,0,0,0,22] := by decide
theorem daily_festival_disjoint : inter daily festival = [] := by decide
theorem daily_union_festival : (daily ++ festival).length = 29 ∧ (daily ++ festival).Nodup := by decide
-- Festival attribution: mostly unattributed (genre-only 11, untitled 5), David 5, Solomon 1.
theorem festival_attribution_counts :
    countAttr festival 8 = 11 ∧ countAttr festival 9 = 5 ∧
    countAttr festival 1 = 5 ∧ countAttr festival 5 = 1 ∧
    countAttr festival 2 = 0 ∧ countAttr festival 3 = 0 := by decide
theorem hallel_attribution : hallel.map attrOf = [8,9,9,9,8,9] := by decide
theorem festival_vs_declared_sets :
    inter festival royal = [132] ∧ inter festival enthronement = [] := by decide
theorem festival_in_census : inCensus festival = [116,117,118,127,131] := by decide
theorem festival_outside_elohistic :
    festival.filter (fun n => 42 ≤ n ∧ n ≤ 83) = [] := by decide

end Assignments
