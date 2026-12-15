# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fernando–Kousik Question 6.4 on permutation in the four-term exponent family

## Original statement

    **Original question.** In *A further study of polynomial* $g_{n,q}$ *over finite fields*, Fernando and Kousik ask which even prime powers $q>2$ and integers $e>2$ make the displayed polynomial a permutation of the field of cardinality $q^e$.
    
    **Formalized classification.** He’s Theorem 1 gives the classification formalized here. Let $n=(q-1)\cdot q^0+(q-2)\cdot q^2+q^e+q^{e+2}$. For these inputs, the polynomial $g_{n,q}(X)=X^q+S_e(X)^2S_2(X)^{q-2}+S_e(X)S_2(X)^{q-1}$ permutes $K$ if and only if $e=4$, $h\not\equiv9\pmod{12}$, and the binary determinant specified below is one.

## Source or original work

    Neranga Fernando and Bhitali Kousik, arXiv:2606.01037v1, 31 May 2026. DOI 10.48550/arXiv.2606.01037. Question 6.4.

## Definitions and assumptions

    Let $h\ge2$ and $e>2$ be integers, $q=2^h$, and $K$ be any field of order $q^e$. Set $S_j(X)=\sum_{i=0}^{j-1}X^{q^i}$, with $S_0=0$.
    
    To compute the indicated determinant, put $d=q^2$, $P=X^d+X+1$, and work in $R=\mathbb F_2[X]/(P)$. For the specified $b$, let $a=X^q+b+b^q$ and $c=a+a^d$. The test requires $c$ to be a unit. Take $u$ to be the unique polynomial of degree less than $d$ representing its inverse modulo $P$. The row $i$, column $j$ entry of the binary matrix is the coefficient of $X^i$ in the remainder of $(au)^j$ modulo $P$, for $0\leq i,j<d$. Here $b=X^{q-2}+X^{q-1}$. The stated congruence guarantees that $c$ is a unit.

## Source attribution

Authors: Neranga Fernando, Bhitali Kousik

Location: Section 6, Question 6.4, printed and PDF page 17

Fernando and Kousik posed the question and recorded the quartic-base degree-four example in Table 1. Zixuan He proved the complete classification in Theorem 1.

Previous manuscript commit: `b151c63854759868aa1fd311e23ddfab599f5528`

## 中文题面

**原问。** 在《有限域上多项式 $g_{n,q}$ 的进一步研究》中，Fernando 与 Kousik 问哪些大于二的偶素数幂 $q$ 和大于二的整数 $e$ 使所列多项式在阶为 $q^e$ 的扩张域上置换。

**形式化分类。** 下述形式化充要条件出自 He 的定理 1。 令 $n=(q-1)\cdot q^0+(q-2)\cdot q^2+q^e+q^{e+2}$。多项式 $g_{n,q}(X)=X^q+S_e(X)^2S_2(X)^{q-2}+S_e(X)S_2(X)^{q-1}$ 在 $K$ 上为置换多项式当且仅当 $e=4$、$h\not\equiv9\pmod{12}$，且下述二元行列式等于一。

## 中文来源说明

Neranga Fernando 与 Bhitali Kousik，arXiv:2606.01037v1，2026 年 5 月 31 日。DOI 10.48550/arXiv.2606.01037。第 6.4 题。
