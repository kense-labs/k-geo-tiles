---- MODULE Contract ----
\* sync: 55bd9172a344aa486073f7b33d85b769c37d5001
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@55bd917
\* anchor accepted: verification/model.k:5@55bd917
\* anchor post: verification/model.k:5@55bd917
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,11,14,15,18,19,22,23,26,27,30,31}
Observed == {10,11,14,15,18,19,22,23,26,27,30,31}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@55bd917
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
