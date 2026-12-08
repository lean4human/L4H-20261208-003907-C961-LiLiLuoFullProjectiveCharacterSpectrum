# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Li, Li and Luo’s Problem 5.1 on full character spectra of finite projective systems

## Original statement

    Prove or refute the following nonexistence claim from Problem 5.1. For every prime power $q$ and all $2\le r\le k-2$ and $k\le n$, if $n-r+1\ge 2^{k-r+1}$, there is no $r$-FCS projective $[n,k]$ system over $\mathbb F_q$. Each character may be realized on a different codimension-$r$ flat anywhere in the ambient projective space.

## Source or original work

    Shitao Li, Yang Li and Gaojun Luo, *Extremal character spectra of finite projective systems*, arXiv:2610.42006v1 (2026), §5, Problem 5.1, p. 24. The target is the equivalent nonexistence formulation stated in the problem.

## Definitions and assumptions

    Let $q$ be any prime power and let $n,k,r$ be integers with $2\le r\le k-2$ and $k\le n$. A projective $[n,k]$ system is a spanning multiset of points in $\mathrm{PG}(k-1,q)$ with positive integer multiplicity on each point in its support and total multiplicity $n$. A codimension-$r$ flat corresponds to a $(k-r)$-dimensional vector subspace of $\mathbb F_q^k$. Its character is the sum of the multiplicities of the points on it. The system has an $r$-full character spectrum ($r$-FCS) when the set of these characters is $\{0,1,\ldots,n-r\}$, or equivalently when the set of complementary characters $n-\operatorname{Char}(\Lambda)$ is $\{r,r+1,\ldots,n\}$.
