---- MODULE Contract ----
\* sync: e16a62cb2e2446f90913d334ca7733e7402290c5
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e16a62c
\* anchor accepted: verification/model.k:5@e16a62c
\* anchor post: verification/model.k:5@e16a62c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e16a62c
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
