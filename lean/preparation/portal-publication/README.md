# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fernando–Kousik Question 6.4 on permutation in the four-term exponent family

## Original statement

    Let $n=(q-1)\cdot q^0+(q-2)\cdot q^2+q^e+q^{e+2}$. Prove that the polynomial $g_{n,q}(X)=X^q+S_e(X)^2S_2(X)^{q-2}+S_e(X)S_2(X)^{q-1}$ permutes $K$ if and only if $e=4$, $h\not\equiv9\pmod{12}$, and the binary determinant specified below is one.

## Source or original work

    Neranga Fernando and Bhitali Kousik, A further study of the coset power-sum polynomial over finite fields. arXiv:2606.01037v1, 31 May 2026. Section 6, Question 6.4, printed and PDF page 17.

## Definitions and assumptions

    Let $h\ge2$ and $e>2$ be integers, $q=2^h$, and $K$ be any field of order $q^e$. Set $S_j(X)=\sum_{i=0}^{j-1}X^{q^i}$, with $S_0=0$.
    
    To compute the indicated determinant, put $d=q^2$, $P=X^d+X+1$, and work in $R=\mathbb F_2[X]/(P)$. For the specified $b$, let $a=X^q+b+b^q$ and $c=a+a^d$. The test requires $c$ to be a unit. Take $u$ to be the unique polynomial of degree less than $d$ representing its inverse modulo $P$. The row $i$, column $j$ entry of the binary matrix is the coefficient of $X^i$ in the remainder of $(au)^j$ modulo $P$, for $0\leq i,j<d$. Here $b=X^{q-2}+X^{q-1}$. The stated congruence guarantees that $c$ is a unit.
