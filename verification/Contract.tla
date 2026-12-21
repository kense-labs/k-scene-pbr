---- MODULE Contract ----
\* sync: 088cc290324db71e02ca3213210ea2a06713bbf7
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@088cc29
\* anchor accepted: verification/model.k:5@088cc29
\* anchor post: verification/model.k:5@088cc29
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4}
Observed == {2,4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@088cc29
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
