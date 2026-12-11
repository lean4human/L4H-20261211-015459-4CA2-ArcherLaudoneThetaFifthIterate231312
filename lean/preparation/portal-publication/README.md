# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer–Laudone Conjecture 5.6 on 231- and 312-avoiders fixed by the fifth iterate

## Original statement

    For each pattern $\sigma\in\{231,312\}$ and each integer $n\geq 0$, let $S_n$ denote the permutations of $[n]=\{1,\ldots,n\}$. Write $\theta:S_n\to S_n$ for the fundamental bijection. Define
    
    $$f_n^5(\sigma)=\#\{\pi\in S_n:\pi\text{ avoids }\sigma,\ \theta^5(\pi)=\pi\},\qquad F_\sigma^5(x)=\sum_{n\geq 0}f_n^5(\sigma)x^n.$$
    
    Prove the following identity for each of the two patterns:
    
    $$F_\sigma^5(x)=\frac{1}{1-x-x^2}.$$

## Source or original work

    Kassie Archer and Robert P. Laudone, Pattern avoidance and the fundamental bijection, arXiv:2407.06338v1 (8 July 2024), DOI 10.48550/arXiv.2407.06338. Section 5, page 19, Conjecture 5.6, the third displayed formula, for the fifth iterate and both patterns 231 and 312.

## Definitions and assumptions

    To compute $\theta(\pi)$, write the disjoint cycles of $\pi$ with the largest element first in each cycle, order the cycles by increasing largest element, and erase the parentheses to read a new permutation in one-line notation. The fifth iterate $\theta^5$ is the fivefold composition of this map. A permutation contains $\sigma$ if there are indices $1\leq i_1<i_2<i_3\leq n$ such that $\pi_{i_r}<\pi_{i_s}$ if and only if $\sigma_r<\sigma_s$ for all $r,s\in\{1,2,3\}$. It avoids $\sigma$ if no such indices exist. The avoidance condition concerns $\pi$ itself, and the fixed-point condition admits least periods one and five. The term of degree zero counts the empty permutation. The identity is interpreted in the ring $\mathbb Z[[x]]$ of formal power series, where the denominator is invertible because its constant term is $1$.
