# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A uniform AKLT gap at the degree threshold for decorated graphs

## Original statement

    For each integer $n\ge 1$, is there a constant $\delta_n>0$ such that the AKLT Hamiltonian on $G^{(n)}$ has spectral gap at least $\delta_n$ for every finite simple graph $G$ with at least one edge and maximum degree at most $3^{n+1}$?

## Source or original work

    Daniil Demin asks whether the uniform lower bound extends to the remaining base degree. Angelo Lucia and Amanda Young proved a sufficient condition on the number of inserted sites. Nicholas Pomata studied the branching threshold on decorated Bethe lattices.

## Definitions and assumptions

    Obtain $G^{(n)}$ by inserting exactly $n$ new vertices into each edge of $G$, using distinct vertices for different edges. Each vertex of degree $r$ in the resulting graph carries spin $r/2$ with state space $\mathbb C^{r+1}$. Sum the orthogonal projectors onto maximal total spin for adjacent pairs, with coefficient one for each unordered edge and the identity on the other sites. The gap is the smallest strictly positive eigenvalue of this sum.
