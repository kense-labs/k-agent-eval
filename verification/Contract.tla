---- MODULE Contract ----
\* sync: 709f43010c6abd5c1c08580bae0af784a1c77757
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@709f430
\* anchor accepted: verification/model.k:5@709f430
\* anchor post: verification/model.k:5@709f430
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,10,11,13,14,15}
Observed == {7,10,11,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@709f430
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
