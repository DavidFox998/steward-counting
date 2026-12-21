/- Worked example: import Steward, read the census verdicts.
   Build with: lake env lean examples/Example.lean -/
import Steward

open StewardPsalter

-- 150 tunes declared; 20 contrafactum classes; 44 members; 106 unique.
#check psalter_length
#check census_class_count
#check census_completeness

-- A pin, computed:
#eval Steward.pairPin [1, 4]
#eval Steward.litePin [1, 4]

-- Phase 3 corpus foundation:
#check Steward.Census.countWhere_partition
#check Steward.Corpus.Alignment.zipAlign_complete
#check Steward.Corpus.TEI.fromApparatus_no_preferred_no_lem
#check Steward.LordsPrayer.package_publishable
#eval Steward.LordsPrayer.hingeSplit Steward.LordsPrayer.kjvMarkers
