# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Triangle inequality for unified-entropy quantum correlations

## Original statement

    For a density operator $\sigma$, define the unified entropy by spectral powers,
    $$S_{(q,s)}(\sigma)=\frac{(\operatorname{Tr}\sigma^q)^s-1}{(1-q)s}.$$
    Let $\Pi^A$, $\Pi^B$ and $\Pi^{AB}$ denote the channels for local projective measurements on $A$, on $B$ and on both factors, respectively. Each measured factor uses a complete rank-one orthogonal projector family. The channel sums $P\rho P$ over all outcomes $P$. Use the identity on an unmeasured factor and tensor products of the local projectors for $\Pi^{AB}$.
    
    For $K\in\{A,B,AB\}$, define the measurement-independent correlation by
    $$D^K_{(q,s)}(\rho)=\min_{\Pi^K}\frac{S_{(q,s)}(\Pi^K(\rho))-S_{(q,s)}(\rho)}{(\operatorname{Tr}\rho^q)^s},$$
    where the minimum ranges over all choices of local projectors of the indicated type.
    
    Does
    $$D^{AB}_{(q,s)}(\rho)\le D^A_{(q,s)}(\rho)+D^B_{(q,s)}(\rho)$$
    hold for every real $q>0$ with $q\ne 1$, every real $s\ne 0$ and every density operator $\rho$ on a product of two finite-dimensional complex Hilbert spaces?

## Source or original work

    G. M. Bosyk, G. Bellomo, S. Zozor, M. Portesi and P. W. Lamberti, Unified entropic measures of quantum correlations induced by local measurements, arXiv:1604.00329v1 (1 April 2016). Physica A 462 (2016), 930–939, DOI 10.1016/j.physa.2016.06.131. §IV, Concluding Remarks, p. 9, paragraph ending “but it remains open if the triangle-like inequality is fulfilled for other entropic measures.” The inequality is Eq. (38) in §II.D, p. 7.

## Definitions and assumptions

    The indices $q,s$ are real with $q>0$, $q\ne 1$ and $s\ne 0$. The local Hilbert spaces $H_A,H_B$ are finite-dimensional over $\mathbb{C}$, with arbitrary local dimensions. The bipartite state $\rho$ on $H_A\otimes H_B$ is positive semidefinite with $\operatorname{Tr}\rho=1$.
