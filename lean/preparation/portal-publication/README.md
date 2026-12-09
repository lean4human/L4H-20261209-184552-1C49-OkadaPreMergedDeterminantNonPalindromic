# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Okada’s Conjecture 9.63 on almost palindromicity of pre-merged determinants

## Original statement

    For every such $\mu,a,b$, form the pre-merged determinant
    $$P(q)=\prod_{i=1}^{\mu}G_q(b_i,a_i)-\prod_{i=1}^{\mu}G_q(b_i,a_{\mu+1-i}).$$
    The weights and base shifts are all $1$, the base tuple is constantly $q$, and the degree shift is $0$.
    
    List the nonzero coefficients of $P(q)$ in order of increasing degree. Prove that the list differs from its reversal.

## Source or original work

    So Okada, Merged-log-concavity of rational functions, almost strictly unimodal sequences, and phase transitions of ideal boson-fermion gases, arXiv:2003.02112v2 (2024). §9.8.3, “On the almost palindromicity,” Conjecture 9.63, p. 96.

## Definitions and assumptions

    Let $\mu\ge 3$ be an integer. Let $a=(a_1,\ldots,a_\mu)$ and $b=(b_1,\ldots,b_\mu)$ be integer tuples satisfying
    $$0\le a_1<\cdots<a_\mu\le b_1<\cdots<b_\mu.$$
    This is Okada’s almost strictly pre-fitting condition.
    
    Write $G_q(n,k)$ for the Gaussian binomial polynomial. For natural numbers $n,k$, it is defined by $G_q(n,0)=1$, $G_q(0,k+1)=0$ and
    $$G_q(n+1,k+1)=G_q(n,k+1)+q^{n-k}G_q(n,k),$$
    where the recurrence uses natural-number subtraction in the exponent.
