# A uniform AKLT gap at the degree threshold for decorated graphs

## Original statement

For each integer $n\ge 1$, is there a constant $\delta_n>0$ such that the AKLT Hamiltonian on $G^{(n)}$ has spectral gap at least $\delta_n$ for every finite simple graph $G$ with at least one edge and maximum degree at most $3^{n+1}$?

## Source or original work

Daniil Demin asks whether the uniform lower bound extends to the remaining base degree. Angelo Lucia and Amanda Young proved a sufficient condition on the number of inserted sites. Nicholas Pomata studied the branching threshold on decorated Bethe lattices.

## Definitions and assumptions

Obtain $G^{(n)}$ by inserting exactly $n$ new vertices into each edge of $G$, using distinct vertices for different edges. Each vertex of degree $r$ in the resulting graph carries spin $r/2$ with state space $\mathbb C^{r+1}$. Sum the orthogonal projectors onto maximal total spin for adjacent pairs, with coefficient one for each unordered edge and the identity on the other sites. The gap is the smallest strictly positive eigenvalue of this sum.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Questions left by the bounds. First question on the decorated gap

https://zenodo.org/records/25552444/files/subcubic-aklt.pdf

Paper 6b31e83ad9872c83a3454e36 / 3 / decor

SHA-256: dff0afcf6780b8c605a51fa45ded1461704c87f3f3f91d6a84959870d57f01d5

Questions left by the bounds, page 29, first question on the decorated gap

For $n\ge1$, does a uniform gap hold for arbitrary bases of maximum degree $3^{n+1}$ with exactly $n$ insertions per edge?
