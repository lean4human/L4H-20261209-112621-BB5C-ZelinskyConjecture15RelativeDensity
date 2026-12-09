# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zelinsky’s Conjecture 15 on relative density in prime-avoiding primitive non-deficient families

## Original statement

    For a positive integer $n$, let $\sigma(n)$ be the sum of its positive divisors, let $\operatorname{rad}(n)$ be the product of its distinct prime divisors, and let $v_p(n)$ be the exponent of $p$ in $n$. Put
    $$
    B=\{n\ge 2 : p^{v_p(n)+1}<2\operatorname{rad}(n)\text{ for every prime }p\mid n\}.
    $$
    Let $C$ be the set of primitive non-deficient positive integers. Its members satisfy $\sigma(n)\ge 2n$ and $\sigma(d)<2d$ for every positive proper divisor $d$ of $n$. For a nonempty finite set $M$ of primes, let $C_M$ consist of those $n\in C$ with $p\nmid n$ for every $p\in M$. Write $S(x)=|\{n\in S:1\le n\le x\}|$. Zelinsky’s Conjecture 15 asks whether, for every such fixed $M$,
    $$
    \lim_{x\to\infty}\frac{(B\cap C_M)(x)}{C_M(x)}=0.
    $$

## Source or original work

    Joshua Zelinsky, Must a Primitive Non-Deficient Number Always Have a Small Component?, Journal of Integer Sequences 29 (2026), Article 26.4.3. Cited text arXiv:2005.12115v5 (3 July 2026), DOI 10.48550/arXiv.2005.12115. §3, printed p. 9 (definitions of B, C, S(x) and C_M) and p. 10 (Conjecture 15). The radical and primitive non-deficiency are introduced in §1, printed p. 1.

## Definitions and assumptions

    The counts include the upper endpoint $x$. In Conjecture 15 the nonempty finite prime set $M$ is fixed as $x\to\infty$. For real $x\ge1$, $S(x)=S(\lfloor x\rfloor)$, so one may take limits along natural numbers.
