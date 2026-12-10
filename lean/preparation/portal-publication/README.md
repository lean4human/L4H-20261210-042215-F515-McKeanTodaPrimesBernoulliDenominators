# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    McKean’s Conjecture 5.6 on Toda primes and Bernoulli denominators

## Original statement

    For a positive integer $n$, let $T(n)$ be the set of odd primes $p$ such that $p-1\mid 4n$ and $\gcd\!\left(p,\frac{4n}{p-1}\right)=1$, and put $t(n)=|T(n)|$. For each positive even integer $k$, let $D_k$ be the denominator of the Bernoulli number $B_k$ in lowest terms. For a value $d$ attained by these denominators, put
    $$
    F(d)=\min\{k>0 : k\text{ is even and }D_k=d\}.
    $$
    
    The conjecture asserts both of the following for all positive integers $a,m$ and every such $d$.
    
    (i) If $F(d)=4a$ and $D_{4am}=D_{4a}$, then $T(am)=T(a)$.
    
    (ii) If $D_{4am}\ne D_{4a}=d$, then $t(am)\ge t(a)$.

## Source or original work

    Stephen McKean, Toda primes, arXiv:2511.19744v1, 24 November 2025. §5.1, Conjecture 5.6(i)–(ii) and Notation 5.5, printed and PDF p. 8. Definition 1.1, §1, printed and PDF p. 1, defines Toda primes.

## Definitions and assumptions

    In (i), $F(d)=4a$ forces $d=D_{4a}$ and excludes every smaller positive even index with that denominator. In (ii), $d=D_{4a}$ is fixed by equality.
