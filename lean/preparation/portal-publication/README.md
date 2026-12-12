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

## Source attribution

Authors: Chakshu Gupta

Location: Conjecture Eleven dot Seven on page twenty-nine, in Section Eleven, subsection Three. Section Three gives the count and Theorem Nine dot Ten gives the polynomial.

Chakshu Gupta posed the conjecture and reported computational agreement through degree eleven. The paper proves the high-region polynomiality and cites the Baxter sequence in its second footnote.

Previous manuscript commit: `4c43d62ad05ffcd452a9732ed664833d6482ae96`

## 中文题面

在 $m\times n$ 网格上，高度函数给每个格子赋予整数高度，满足 $h(1,1)=0$，并且每条网格边的两端都满足 $|h(u)-h(v)|=1$。若一个格子的所有邻格都比它高一，则该格为严格局部极小值格。若所有邻格都比它低一，则该格为严格局部极大值格。记 $E_d(m,n)$ 为严格局部极值格总数恰为 $d$ 的高度函数个数。当 $m,n\ge 2$ 时，按原文的高度函数对应，这也是三浦折叠翻转图中度数为 $d$ 的顶点数。

对每个 $d\ge 4$，令 $p_d(X,Y)\in\mathbb{Q}[X,Y]$ 为满足 $p_d(m,n)=E_d(m,n)$ 对所有 $m,n\ge d-1$ 成立的唯一多项式。定义
$$
B_d^{(d-2)}(n)=E_d(d-2,n)-p_d(d-2,n),\qquad n\ge d-1.
$$
Baxter 数从 $k=1$ 编号，前三项为 $\operatorname{Bax}(1)=1,\operatorname{Bax}(2)=2,\operatorname{Bax}(3)=6$。其公式为
$$
\operatorname{Bax}(k)=
\frac{\displaystyle\sum_{i=0}^{k-1}
\binom{k+1}{i}\binom{k+1}{i+1}\binom{k+1}{i+2}}
{(k+1)\binom{k+1}{2}}.
$$

Gupta 猜想，对每个 $d\ge 4$，边界修正 $B_d^{(d-2)}$ 在上述范围内为一次多项式，首项系数为 $-4\operatorname{Bax}(d-3)$。等价地，对每个这样的 $d$，存在一个有理数 $c_d$，使得每个整数 $n\ge d-1$ 都满足
$$
B_d^{(d-2)}(n)=c_d-4\operatorname{Bax}(d-3)n.
$$

## 中文假设

网格的行列数和极值格总数均为整数。两个格子相邻，当且仅当一个坐标相差一且另一个坐标相同。判定严格局部极值时考察格子的每一个网格邻格，边界格和角格也按此规则判定。题面所用有理系数多项式的存在性和唯一性由 Gupta 的第九点十定理给出。
