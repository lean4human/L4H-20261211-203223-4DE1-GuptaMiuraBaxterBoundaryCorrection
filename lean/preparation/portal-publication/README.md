# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gupta’s Baxter boundary correction for the Miura-ori flip graph

## Original statement

    On the $m\times n$ grid, a height function assigns an integer to each cell, has $h(1,1)=0$, and satisfies $|h(u)-h(v)|=1$ on every grid edge. A cell is a strict local minimum if all its neighbours have height one higher, and a strict local maximum if all its neighbours have height one lower. Let $E_d(m,n)$ count these height functions with exactly $d$ strict local extrema in total. By the height-function correspondence, this counts the degree-$d$ vertices of the Miura-ori flip graph for $m,n\ge 2$.
    
    For each $d\ge 4$, let $p_d(X,Y)\in\mathbb{Q}[X,Y]$ be the unique polynomial with $p_d(m,n)=E_d(m,n)$ for all $m,n\ge d-1$. Define
    $$
    B_d^{(d-2)}(n)=E_d(d-2,n)-p_d(d-2,n),\qquad n\ge d-1.
    $$
    For $k\ge 1$, the Baxter numbers are indexed by $\operatorname{Bax}(1)=1,\operatorname{Bax}(2)=2,\operatorname{Bax}(3)=6$. Equivalently, they are given by
    $$
    \operatorname{Bax}(k)=
    \frac{\displaystyle\sum_{i=0}^{k-1}
    \binom{k+1}{i}\binom{k+1}{i+1}\binom{k+1}{i+2}}
    {(k+1)\binom{k+1}{2}}.
    $$
    
    Gupta conjectures that for every $d\ge 4$ the correction $B_d^{(d-2)}$ is a polynomial of degree one on this range, with leading coefficient $-4\operatorname{Bax}(d-3)$. Equivalently, for each such $d$ there is a single $c_d\in\mathbb{Q}$ such that for every integer $n\ge d-1$,
    $$
    B_d^{(d-2)}(n)=c_d-4\operatorname{Bax}(d-3)n.
    $$

## Source or original work

    Chakshu Gupta, One construction for the Miura-ori flip-graph degree sequence, arXiv 2607.05567v3, Conjecture Eleven dot Seven on page twenty-nine.

## Definitions and assumptions

    The grid dimensions and the number of extrema are integers. Two cells are neighbours when they differ by one in a single coordinate. A strict local extremum is tested against all its grid neighbours, including at edges and corners. The existence and uniqueness of the rational polynomial used in the statement follow from Gupta’s Theorem Nine dot Ten.
