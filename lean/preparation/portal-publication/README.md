# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alkan’s first-occurrence conjecture for OEIS A335925

## Original statement

    Let $a$ be the positive-index sequence A335925 defined by $a(1)=1$ and
    
    $$a(n)=a\!\left(\left\lfloor\frac{n-1}{a(n-1)}\right\rfloor\right)+1\qquad(n\ge 2).$$
    
    Let $T$ be A000522, indexed from zero, so that $T(0)=1$ and $T(r+1)=(r+1)T(r)+1$ for every integer $r\ge 0$. Alkan conjectured that for every positive integer $m$, the least positive index $k$ with $a(k)=m$ is $T(m-1)$. That is, $a(T(m-1))=m$, and every positive $k$ with $a(k)=m$ satisfies $T(m-1)\le k$.

## Source or original work

    Altug Alkan, The On-Line Encyclopedia of Integer Sequences, entry A335925 (June 30, 2020), NAME and COMMENTS.

## Definitions and assumptions

    The quotient is rounded down. The Lean definition assigns $a(0)=1$ to define a function on all natural numbers. For positive indices, the recurrence gives $1\le a(n)\le n$, so each quotient index in the recurrence is positive.
