---- MODULE Contract ----
\* sync: a6e576e1b371b9f85fe0deab1c09b233fb3765d9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a6e576e
\* anchor accepted: verification/model.k:5@a6e576e
\* anchor post: verification/model.k:5@a6e576e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,15}
Observed == {3,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a6e576e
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
