-- StewardMusic: interval-pin invariance under transposition, by decide.
-- Ode to Joy theme (Mutopia 528, G major), phrases as statements.
-- No sorry, no axioms; #print axioms checked below.

def pairPin (vals : List Int) : Nat × Int :=
  (vals.length, vals.foldl (· + ·) 0)

def liteSFrom : Int -> List Int -> Int
  | _, [] => 0
  | pos, v :: vs => pos * v + liteSFrom (pos + 1) vs

def liteS (vals : List Int) : Int := liteSFrom 1 vals

def intervalVals (notes : List Int) : List Int :=
  match notes with
  | [] => []
  | x :: xs => 0 :: (xs.zip notes).map (fun p => p.1 - p.2)


def phrase1 : List Int := [71, 71, 72, 74, 74, 72, 71, 69, 67, 67, 69, 71, 71, 69, 69]

def phrase1T : List Int := [76, 76, 77, 79, 79, 77, 76, 74, 72, 72, 74, 76, 76, 74, 74]

theorem phrase1_interval_pair_invariant :
    pairPin (intervalVals phrase1) = pairPin (intervalVals phrase1T) := by decide

theorem phrase1_interval_lite_invariant :
    liteS (intervalVals phrase1) = liteS (intervalVals phrase1T) := by decide

theorem phrase1_absolute_pair : pairPin phrase1 = (15, 1057) := by decide

def phrase2 : List Int := [71, 71, 72, 74, 74, 72, 71, 69, 67, 67, 69, 71, 69, 67, 67]

def phrase2T : List Int := [76, 76, 77, 79, 79, 77, 76, 74, 72, 72, 74, 76, 74, 72, 72]

theorem phrase2_interval_pair_invariant :
    pairPin (intervalVals phrase2) = pairPin (intervalVals phrase2T) := by decide

theorem phrase2_interval_lite_invariant :
    liteS (intervalVals phrase2) = liteS (intervalVals phrase2T) := by decide

theorem phrase2_absolute_pair : pairPin phrase2 = (15, 1051) := by decide

def phrase3 : List Int := [69, 69, 71, 67, 69, 71, 72, 71, 67, 69, 71, 72, 71, 69, 67, 69, 62]

def phrase3T : List Int := [74, 74, 76, 72, 74, 76, 77, 76, 72, 74, 76, 77, 76, 74, 72, 74, 67]

theorem phrase3_interval_pair_invariant :
    pairPin (intervalVals phrase3) = pairPin (intervalVals phrase3T) := by decide

theorem phrase3_interval_lite_invariant :
    liteS (intervalVals phrase3) = liteS (intervalVals phrase3T) := by decide

theorem phrase3_absolute_pair : pairPin phrase3 = (17, 1176) := by decide

def phrase4 : List Int := [71, 71, 72, 74, 74, 72, 71, 69, 67, 67, 69, 71, 69, 67, 67]

def phrase4T : List Int := [76, 76, 77, 79, 79, 77, 76, 74, 72, 72, 74, 76, 74, 72, 72]

theorem phrase4_interval_pair_invariant :
    pairPin (intervalVals phrase4) = pairPin (intervalVals phrase4T) := by decide

theorem phrase4_interval_lite_invariant :
    liteS (intervalVals phrase4) = liteS (intervalVals phrase4T) := by decide

theorem phrase4_absolute_pair : pairPin phrase4 = (15, 1051) := by decide

#print axioms phrase1_interval_pair_invariant

#print axioms phrase1_interval_lite_invariant

#print axioms phrase1_absolute_pair

#print axioms phrase2_interval_pair_invariant

#print axioms phrase2_interval_lite_invariant

#print axioms phrase2_absolute_pair

#print axioms phrase3_interval_pair_invariant

#print axioms phrase3_interval_lite_invariant

#print axioms phrase3_absolute_pair

#print axioms phrase4_interval_pair_invariant

#print axioms phrase4_interval_lite_invariant

#print axioms phrase4_absolute_pair
