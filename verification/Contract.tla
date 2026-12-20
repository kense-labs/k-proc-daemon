---- MODULE Contract ----
\* sync: a79f040f9a853c7e65f588b6d3a3d049ebaabb84
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a79f040
\* anchor accepted: verification/model.k:5@a79f040
\* anchor post: verification/model.k:5@a79f040
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,15}
Observed == {3,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a79f040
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
