---- MODULE Contract ----
\* sync: 1973c5fb365e00398e389270a31f415d7ed78fb1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1973c5f
\* anchor accepted: verification/model.k:5@1973c5f
\* anchor post: verification/model.k:5@1973c5f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,10,11,13,14,15}
Observed == {7,10,11,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1973c5f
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
