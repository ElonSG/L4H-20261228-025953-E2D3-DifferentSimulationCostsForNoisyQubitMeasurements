# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do general noisy qubit measurements ever need more parent outcomes than spin measurements?

## Original statement

    There exist a visibility $0\le r\le 1/2$ and an integer $n\ge1$ such that a single parent measurement with at most $n$ outcomes can simulate every noisy qubit spin measurement at visibility $r$, but no parent with at most $n$ outcomes can simulate every noisy finite qubit positive operator valued measurement at that same visibility.

## Source or original work

    Yujie Zhang and Eric Chitambar asked about finite shared randomness with the hidden states left free. They also exhibited a separation for one prescribed parent. Yujie Zhang, Jiaxuan Zhang and Eric Chitambar state the comparison of minimum costs in the journal article. The unrestricted compatibility threshold was also obtained independently by Martin J. Renner.

## Definitions and assumptions

    A qubit measurement is a nonempty finite family of positive semidefinite complex matrices of size two summing to the identity $I$. Spin measurements consist of two complementary projections of rank one in an arbitrary basis. A parent $G=(G_j)$ is any qubit measurement. It simulates a noisy measurement obtained from $M=(M_a)$ if there are real numbers $p(a\mid j)\ge0$ with $\sum_a p(a\mid j)=1$ for each $j$ and $rM_a+(1-r)\operatorname{tr}(M_a)I/2=\sum_j p(a\mid j)G_j$ for each $a$. Responses may depend on $M$. Each family has its own choice of a common parent. The cost is the least parent outcome count, taken as infinite if no finite parent works.
