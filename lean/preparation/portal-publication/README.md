# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shannon branch-and-bound conjecture for the identity stabilizer branch

## Original statement

    In the identity branch, for each $d\in B_N$ let the stabilizer basis amplitude at $x\in B_N$ be
    
    $$\phi_d(x)=2^{-N/2}(-1)^{x^{\mathsf{T}}(\operatorname{diag}(d)+Q')x}\mathrm{i}^{\sum_{j=1}^N\widetilde{c}_j\widetilde{x}_j}.$$
    
    Define the measurement law and the comparison law by
    
    $$p_{Q',c}(d)=\left|\sum_{x\in B_N}\overline{\phi_d(x)}\,\psi(x)\right|^2,\qquad q(d)=\left|\sum_{x\in B_N}2^{-N/2}(-1)^{d\cdot x}|\psi(x)|\right|^2.$$
    
    Here $d\cdot x$ is the binary dot product. Let $S_1(r)=-\sum_{d\in B_N}r(d)\ln r(d)$ be the Shannon entropy in nats, with $0\ln 0=0$. Does the following inequality hold for every $N,\psi,Q',c$ satisfying the stated assumptions?
    
    $$S_1(q)\le S_1(p_{Q',c})$$

## Source or original work

    Poetri Sonya Tarabunga, Martina Frau, Tobias Haug, Emanuele Tirrito and Lorenzo Piroli, A nonstabilizerness monotone from stabilizerness asymmetry, arXiv:2411.05766v1 (2024). §V.C, p. 10, the paragraph beginning “We employed this method” that conjectures Eq. (69) for α = 1. The standard form, the two laws, and Eq. (69) are on p. 9. The target specializes to k = N and R = I_N.

## Definitions and assumptions

    Take $N\ge 1$, $B_N=\mathbb{F}_2^N$, $\psi:B_N\to\mathbb{C}$ with $\sum_{x\in B_N}|\psi(x)|^2=1$, a strictly upper-triangular matrix $Q'\in\mathbb{F}_2^{N\times N}$, and $c\in B_N$. In the stabilizer standard form, $k=N$ and $R=I_N$, so the translation quotient has the single representative $t=0$. In an exponent of $-1$, use the representative $0$ or $1$ of the binary-field value. In the exponent of $\mathrm{i}$, the tildes denote the representatives $0,1$ and the sum is taken in the integers.
