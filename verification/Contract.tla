---- MODULE Contract ----
\* sync: 45d3dfd05ee8ac52840c62c0338876f9c9d85ba8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@45d3dfd
\* anchor accepted: verification/model.k:5@45d3dfd
\* anchor post: verification/model.k:5@45d3dfd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5,6,7,8,9,10,11,12}
Observed == {4,5,6,7,8,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@45d3dfd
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
