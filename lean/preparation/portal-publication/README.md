# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kravitz’s nonhook chromatic Schur coefficient question

## Original statement

    For every partition $\lambda$ of a positive integer $n$ whose second largest part satisfies $\lambda_2\ge 2$, does there exist an undirected simple graph $G$ on $n$ vertices such that the coefficient $[s_\lambda]X_G$ of $s_\lambda$ in the ordinary chromatic symmetric function $X_G$ is strictly negative?

## Source or original work

    Noah Kravitz, e-positive partitions for chromatic symmetric functions, arXiv:2606.10176v2, 26 July 2026. DOI 10.48550/arXiv.2606.10176. §1.2, “Further questions,” p. 2, third paragraph. “The problem for non-hook partitions remains open.” §1.1, p. 1, defines the ordinary chromatic symmetric function and hook partitions.

## Definitions and assumptions

    The parts are listed in weakly decreasing order. The condition $\lambda_2\ge 2$ means that $\lambda$ is nonhook. The ordinary chromatic symmetric function is $X_G=\sum_\chi\prod_{v\in V(G)}x_{\chi(v)}$, where $\chi$ runs over proper vertex colorings with positive-integer colors. In Lean, set $m=\ell(\lambda)$ and let $P$ be the specialization of $X_G$ to the first $m$ variables. The coefficient $[s_\lambda]X_G$ equals the coefficient of $\prod_{i=1}^m x_i^{\lambda_i+m-i}$ in $\det(x_j^{m-i})_{1\le i,j\le m}\,P$. Schur functions indexed by partitions with more than $m$ parts vanish under specialization. After multiplication by the determinant, each remaining Schur term becomes an alternant whose unique strictly decreasing exponent vector has coefficient $1$. Those vectors are distinct across partitions.
