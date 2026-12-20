---- MODULE Contract ----
\* sync: c4bc9f29cb1df4b34d1e21549d2fddd01fc7ceed
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c4bc9f2
\* anchor accepted: verification/model.k:5@c4bc9f2
\* anchor post: verification/model.k:5@c4bc9f2
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,8,10,12}
Observed == {6,8,10,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c4bc9f2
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
