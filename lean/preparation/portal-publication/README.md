# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s OEIS A233196 generating-function conjecture for two-column eight-colour arrays

## Original statement

    Prove Barker's conjecture that the ordinary generating function for these normalized colourings is
    $$\sum_{n\ge 1}a(n)x^n=\frac{x(1-17x+40x^2)}{(1-4x)(1-16x)}.$$
    Equivalently, as the denominator has constant coefficient $1$, prove the formal power series identity over $\mathbb{Z}$
    $$(1-4x)(1-16x)\sum_{n\ge 0}a(n)x^n=x(1-17x+40x^2).$$

## Source or original work

    R. H. Hardin, OEIS A233196 (5 December 2013). Generating-function conjecture by Colin Barker (10 October 2018), FORMULA.

## Definitions and assumptions

    For every integer $n\ge 1$, let $a(n)$ count the arrays $A=(A_{i,j})$ with $0\le i<n$, $j\in\{0,1\}$ and entries in $\{0,1,\ldots,7\}$. Require $A_{0,0}=0$. For each horizontal, vertical or antidiagonal bond, the two entries $u,v$ must obey $u\ne v$ and $u+v\ne 7$. The bonds are $(i,0)$–$(i,1)$ for every row and $(i,j)$–$(i+1,j)$ for both columns and $(i,1)$–$(i+1,0)$ whenever $i+1<n$.
    
    Use row-major order (increasing row, then increasing column). Every occurrence of a colour in $\{2,3,4,5,6\}$ must have an earlier $1$, every occurrence in $\{3,4,5\}$ an earlier $2$, and every $4$ an earlier $3$. Colours need only occur if required by these rules. Set $a(0)=0$ in accordance with the positive-height indexing and the top-left-cell requirement.
