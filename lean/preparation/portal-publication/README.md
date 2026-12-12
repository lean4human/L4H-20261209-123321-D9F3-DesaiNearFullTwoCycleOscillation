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

## Source attribution

Authors: Aryan Desai

Location: arXiv:2612.04448v1, §17, Question 17.4 (printed and PDF p. 34), in the near-full range of Remark 1.11 (p. 7). The weighted quantity is from Proposition 17.2 (p. 33).

Desai posed Question 17.4, proved the critical-window limit of the unweighted kernel in Theorem 1.10, and gave exact formulas at k = n − 1 in Theorem 17.3. TrureTuring (The Omega Institute) registered and proved the two limits in this near-full formulation in DesaiOscillationThreshold.critical_limit and DesaiOscillationThreshold.supercritical_limit.

Previous manuscript commit: `ae8930d2d090493f54077107cc13a6f468d9c348`

## 中文题面

在 $S_n$ 中独立均匀选取两个 $k$-轮换，记其支集为 $A,B$，令 $M=|A\cap B|$。交集大小的分布为
$$
\Pr(M=m)=\frac{\binom{k}{m}\binom{n-k}{k-m}}{\binom{n}{k}}
\qquad (0\le m\le k).
$$
记 $a=k-m$，对 $m\ge2$ 定义
$$
C(k,m)=m(m-1)+\frac{2a(a-1)(m-1)}{m+1}
                 +\frac{2a(m+k)(m-1)}{m}.
$$
命题 17.2 中缩放后的奇偶修正项为
$$
T(n,k)=n(n-1)\operatorname{Osc}_k(n)
      =\sum_{m=2}^{k}\Pr(M=m)(-1)^m\frac{C(k,m)}{(m-1)(m+2)}.
$$

在近满长区间内，$T(n,k)$ 是否在如下意义下与未加权的重叠核 $\kappa(1)=\mathbb E[(-1)^M]$ 具有相同阈值？任取整数序列 $k=k(n)$，使得对充分大的 $n$ 有 $2\le k(n)\le n\le2k(n)$，并令 $c(n)=n-k(n)$。当 $n\to\infty$ 时，以下两条是否均成立？

1. 对每个有限实数 $\lambda\ge0$，若 $c(n)^2/n\to\lambda$，则 $(-1)^nT(n,k(n))\to e^{-2\lambda}$。
2. 若 $c(n)^2/n\to+\infty$，则 $T(n,k(n))\to0$。
