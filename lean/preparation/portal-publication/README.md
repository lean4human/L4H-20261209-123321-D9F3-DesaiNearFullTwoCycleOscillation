# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Parity threshold for products of two near-full cycles (Desai, Question 17.4)

## Original statement

    Choose two independent uniform $k$-cycles in $S_n$, let $A,B$ be their supports, and set $M=|A\cap B|$. The overlap has probability
    $$
    \Pr(M=m)=\frac{\binom{k}{m}\binom{n-k}{k-m}}{\binom{n}{k}}
    \qquad (0\le m\le k).
    $$
    Writing $a=k-m$, define for $m\ge2$
    $$
    C(k,m)=m(m-1)+\frac{2a(a-1)(m-1)}{m+1}
                     +\frac{2a(m+k)(m-1)}{m}.
    $$
    The scaled parity correction from Proposition 17.2 is
    $$
    T(n,k)=n(n-1)\operatorname{Osc}_k(n)
          =\sum_{m=2}^{k}\Pr(M=m)(-1)^m\frac{C(k,m)}{(m-1)(m+2)}.
    $$
    
    In the near-full range, does $T(n,k)$ have the same threshold as the unweighted overlap kernel $\kappa(1)=\mathbb E[(-1)^M]$ in the following sense? For every integer sequence $k=k(n)$ with $2\le k(n)\le n\le 2k(n)$ eventually, set $c(n)=n-k(n)$. As $n\to\infty$, do both statements hold?
    
    1. For each finite real $\lambda\ge0$, if $c(n)^2/n\to\lambda$, then $(-1)^nT(n,k(n))\to e^{-2\lambda}$.
    2. If $c(n)^2/n\to+\infty$, then $T(n,k(n))\to0$.

## Source or original work

    Aryan Desai, Separation Probabilities for Products of Two Random Cycles, arXiv:2612.04448v1 (2 December 2026). §17, Question 17.4, “Does Osc_k(n) obey the same threshold as κ(1)?” (printed and PDF p. 34). Proposition 17.2 (p. 33) defines the weighted oscillation. Theorem 1.10 and Remark 1.11 (p. 7) give the kernel comparison and the near-full regime.

## Definitions and assumptions

    The size $n$ tends to infinity through the natural numbers. The cycle length $k(n)$ is natural and satisfies $2\le k(n)\le n\le2k(n)$ for all sufficiently large $n$. The cycles are sampled independently with the same length. The regime allows $k(n)=n$ and $n=2k(n)$.
