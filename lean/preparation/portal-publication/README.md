# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s OEIS A233176 generating function for three-row six-colour arrays

## Original statement

    Prove Barker’s proposed ordinary generating function for the array counts defined below.
    
    $$F(x)=\frac{x(11-272x-576x^2+20992x^3-53248x^4)}{(1-8x)(1-24x-256x^2+1024x^3)}.$$

## Source or original work

    R. H. Hardin, OEIS A233176 (5 December 2013). Colin Barker, “Empirical g.f.” in FORMULA (10 October 2018).

## Definitions and assumptions

    For each integer $n\ge 1$, let $a(n)$ count the $3\times n$ arrays with entries in $\{0,1,2,3,4,5\}$ that satisfy all three conditions.
    
    1. The upper-left entry is $0$.
    2. For any two entries in consecutive columns whose row indices differ by at most $1$, the entries are unequal and their sum is different from $5$. This applies to horizontal neighbours and both diagonals. Vertical neighbours in a column are unrestricted.
    3. Read each row from left to right, starting with the top row. Every occurrence of $2$, $3$, or $4$ has an earlier $1$, and every occurrence of $3$ has an earlier $2$. Colours may be absent.
    
    Set $a(0)=0$ and let $F(x)=\sum_{n\ge 0}a(n)x^n\in\mathbb{Z}[[x]]$.
