/- Lord's Prayer, NASB 1995 stratum, 2026-12-15, David's order
   ("Can we do NASB, I hate that thee and thou crap").
   Declaration before counting: Matthew 6:9-13, NASB 1995 text
   verified from David's private NASB95 module (Lockman 2021-06-15
   data release). Grain: word token, lowercased, punctuation
   stripped. Two strata declared, never merged: (A) without the
   bracketed doxology, parallel to the Greek study 37817d21;
   (B) with bracketed doxology as printed in NASB95 v13.
   Small quoted set. Scripture quotations taken from the
   New American Standard Bible (NASB), Copyright 1960, 1962,
   1963, 1968, 1971, 1972, 1973, 1975, 1977, 1995 by
   The Lockman Foundation. Used by permission. All rights reserved.
   No imports, no sorry, no axiom. -/
namespace LordsPrayerNASB

def v9 : List String := ["pray","then","in","this","way","our","father","who","is","in","heaven","hallowed","be","your","name"]
def v10 : List String := ["your","kingdom","come","your","will","be","done","on","earth","as","it","is","in","heaven"]
def v11 : List String := ["give","us","this","day","our","daily","bread"]
def v12 : List String := ["and","forgive","us","our","debts","as","we","also","have","forgiven","our","debtors"]
def v13 : List String := ["and","do","not","lead","us","into","temptation","but","deliver","us","from","evil"]
def doxology : List String := ["for","yours","is","the","kingdom","and","the","power","and","the","glory","forever","amen"]
def prayer : List String := v9 ++ v10 ++ v11 ++ v12 ++ v13
def prayerWithDoxology : List String := prayer ++ doxology
def petitions : List String := ["hallowed","come","done","give","forgive","lead","deliver"]

theorem verse_words : [v9.length, v10.length, v11.length, v12.length, v13.length] = [15,14,7,12,12] := by decide
theorem total_words : prayer.length = 60 := by decide
theorem total_words_with_doxology : prayerWithDoxology.length = 73 := by decide
theorem total_letters : (prayer.map String.length).foldl (·+·) 0 = 231 := by decide
theorem seven_petitions : petitions.length = 7 := by decide
theorem petitions_all_present : petitions.all (fun w => prayer.contains w) = true := by decide
/- The NASB keeps the Greek architecture exactly: your = σου = 3,
   all in the thou-half, zero in the us-half. -/
theorem your_three : (prayer.filter (· = "your")).length = 3 := by decide
theorem your_only_thou_half : ((v11 ++ v12 ++ v13).filter (· = "your")).length = 0 := by decide
theorem our_four : (prayer.filter (· = "our")).length = 4 := by decide
theorem us_four : (prayer.filter (· = "us")).length = 4 := by decide
theorem we_one : (prayer.filter (· = "we")).length = 1 := by decide
theorem first_person_plural_nine :
  ((prayer.filter (fun w => w = "our" || w = "us" || w = "we")).length) = 9 := by decide
theorem and_two : (prayer.filter (· = "and")).length = 2 := by decide
theorem as_twice : (prayer.filter (· = "as")).length = 2 := by decide
theorem heaven_twice : (prayer.filter (· = "heaven")).length = 2 := by decide
theorem no_thee_thou_thy :
  ((prayerWithDoxology.filter (fun w => w = "thee" || w = "thou" || w = "thy" || w = "thine")).length) = 0 := by decide
theorem bread_verse_shortest : v11.length < v12.length ∧ v11.length < v13.length ∧ v11.length < v10.length := by decide
theorem opens_father : v9[6]? = some "father" := by decide
theorem closes_evil : prayer.getLast? = some "evil" := by decide
theorem doxology_amen : prayerWithDoxology.getLast? = some "amen" := by decide
theorem yours_once_in_doxology : (doxology.filter (· = "yours")).length = 1 := by decide
end LordsPrayerNASB
#print axioms LordsPrayerNASB.total_words
