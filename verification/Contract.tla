---- MODULE Contract ----
\* sync: 8cb8e7dc57f93112db81e38745bae0616f37926d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8cb8e7d
\* anchor accepted: verification/model.k:5@8cb8e7d
\* anchor post: verification/model.k:5@8cb8e7d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4}
Observed == {2,4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8cb8e7d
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
