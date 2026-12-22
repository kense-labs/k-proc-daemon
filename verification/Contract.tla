---- MODULE Contract ----
\* sync: fcb300bd19e03816835179e3625ed7f44ad546d5
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@fcb300b
\* anchor accepted: verification/model.k:5@fcb300b
\* anchor post: verification/model.k:5@fcb300b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,15,16,17}
Observed == {3,15,16,17}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@fcb300b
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
