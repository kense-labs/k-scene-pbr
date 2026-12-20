---- MODULE Contract ----
\* sync: f4e1d485af87c735c3062c3d26a46184b04fd065
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f4e1d48
\* anchor accepted: verification/model.k:5@f4e1d48
\* anchor post: verification/model.k:5@f4e1d48
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4}
Observed == {2,4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f4e1d48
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
