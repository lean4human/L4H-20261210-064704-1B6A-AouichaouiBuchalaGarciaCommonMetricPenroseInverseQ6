# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Aouichaoui–Buchała–Garcia Question 6 on the Moore–Penrose inverse of a 2-partial isometry

## Original statement

    Let $H$ be a complex Hilbert space and let $T\in\mathcal{B}(H)$ be a bounded linear operator. Write $T^*$ for its adjoint in the original inner product. Assume $T$ is a 2-partial isometry, meaning
    $$
    T\beta_2(T)=0,\qquad \beta_2(T)=I-2T^*T+(T^*)^2T^2.
    $$
    Set $S=2T^*-(T^*)^2T$. Must there exist a positive-definite complex inner product $g$ on the underlying vector space of $H$ for which $S$ is the Moore–Penrose inverse of $T$? The same $g$ must satisfy the four Penrose conditions
    $$
    TST=T,\qquad STS=S,
    $$
    and, for all $x,y\in H$,
    $$
    \begin{aligned}
    g(TSx,y)&=g(x,TSy),\\
    g(STx,y)&=g(x,STy).
    \end{aligned}
    $$

## Source or original work

    Mohamed Amine Aouichaoui, Michał Buchała, and Stephan Ramon Garcia, On m-partial isometries: spectra, weighted shifts, and similarity, arXiv:2606.12865v1, 11 June 2026. DOI 10.48550/arXiv.2606.12865. §6 “Further research”, Question 6 and the preceding paragraph, p. 17.

## Definitions and assumptions

    The original Hilbert structure determines $\beta_2(T)$ and $S$. The inner product $g$ may depend on $T$. Any positive-definite complex inner product on the same vector space is allowed.
