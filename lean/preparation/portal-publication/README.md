# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does applying the same diagonal orthogonal covariant PPT map twice break entanglement?

## Original statement

    For every integer $d\ge 1$ and every complex-linear map $\Phi:M_d(\mathbb C)\to M_d(\mathbb C)$ that is PPT and covariant under diagonal orthogonal matrices, is $\Phi\circ\Phi$ entanglement breaking?

## Source or original work

    Satvik Singh and Ion Nechita asked about a pair of maps. Aabhas Gulati, Ion Nechita and Sang-Jun Park ask separately about one map used twice. Their article gives a bound of three iterations. The companion preprint reports a counterexample for different maps and a positive result for squares through dimension five.

## Definitions and assumptions

    Use matrix units $E_{ij}$ in one fixed basis. Covariance means $\Phi(DXD)=D\Phi(X)D$ for every matrix $X$ and every diagonal $D$ with entries in $\{1,-1\}$. For a map $F$ let $J(F)=\sum_{i,j=1}^d F(E_{ij})\otimes E_{ij}$. The PPT conditions are $J(\Phi)\succeq0$ and $\sum_{i,j=1}^d\Phi(E_{ij})\otimes E_{ji}\succeq0$. A map $F$ is entanglement breaking exactly when $J(F)=\sum_{k=1}^r A_k\otimes B_k$ for some integer $r\ge0$ and positive semidefinite complex matrices $A_k,B_k$ of size $d$. The empty sum is zero. No trace or unit preservation is required.
