---- MODULE Contract ----
\* sync: d2cb421ad30f94747c6cfe4c07d0a2f59852ec6e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d2cb421
\* anchor accepted: verification/model.k:5@d2cb421
\* anchor post: verification/model.k:5@d2cb421
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,15,25,30}
Observed == {9,15,25,30}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d2cb421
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
