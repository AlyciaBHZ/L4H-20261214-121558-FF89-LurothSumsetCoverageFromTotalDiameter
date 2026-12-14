# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Modulo-one coverage of Lüroth sumsets with total diameter greater than one

## Original statement

    For each integer $k\ge 2$, let $L_{\ge k}$ be the set of real numbers $x\in(0,1]$ whose Lüroth digits are all at least $k$. That is, $x\in L_{\ge k}$ precisely when there is a sequence of integers $d_i\ge k$ such that $$x=\sum_{i=1}^{\infty}\frac{1}{d_i\prod_{\ell=1}^{i-1}d_\ell(d_\ell-1)},$$ with the empty product equal to one.
    
    Under the total diameter assumption, does the Minkowski sum always cover every residue class modulo one? In symbols, does $$L_{\ge k_1}+\cdots+L_{\ge k_n}\equiv\mathbb R\pmod 1$$ hold? Equivalently, for every $r\in\mathbb R$, must there exist for each $j$ a number $x_j\in L_{\ge k_j}$ and an integer $m$ with $\sum_{j=1}^{n}x_j=r+m$?

## Source or original work

    Maiken Gravgaard and Ying Wai Lee, Decomposition of real numbers into sums of Lüroth sets, arXiv:2506.12513v2, 17 February 2026. Section 2.1, printed and PDF page 7, the paragraph after Theorem 2.3 and before Corollary 2.4 that asks about the necessity of condition (2.2).

## Definitions and assumptions

    Let $n\ge 1$ and $k_1,\ldots,k_n$ be integers with every $j$ satisfying $k_j\ge 2$. Assume that $$\sum_{j=1}^{n}\frac{k_j-1}{k_j(k_j-1)-1}>1.$$ No restriction on the spacing between the thresholds is imposed.
