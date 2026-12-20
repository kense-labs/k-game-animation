---- MODULE Contract ----
\* sync: 65be0d91e12f51a0eb97967838239a34b18da112
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@65be0d9
\* anchor accepted: verification/model.k:5@65be0d9
\* anchor post: verification/model.k:5@65be0d9
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@65be0d9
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
