---- MODULE Contract ----
\* sync: 437ea3db5e4eea222e8853954a8a992be3c015d8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@437ea3d
\* anchor accepted: verification/model.k:5@437ea3d
\* anchor post: verification/model.k:5@437ea3d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4}
Observed == {2,4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@437ea3d
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
