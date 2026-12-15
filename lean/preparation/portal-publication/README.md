# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Growth bound for core atomic families

## Original statement

    As $k\to\infty$, $a_d(k)\le k^{dk}\exp((U+o(1))k)$.

## Source or original work

    Oren Dubin and Yuval Peled, arXiv 2612.01128v1, Lemma A.2.

## Definitions and assumptions

    Fix $d\ge2$. On $d+1$ vertices the only atomic family consists of the full set. On larger sets it is a union of two atomic families on proper subsets covering the set and intersecting in $d$ vertices. On $[k]$ let $t_d(k)$ count atomic families and $a_d(k)$ those with each vertex in at least two members. For $0<a,\beta<1/2$ and $x>0$ put $h(u)=(d-1)\frac{u}{1-u}\log u-2\log(1-u)$, $\eta=\max\{h(\beta),h(2\beta)\}$, $H(u)=-u\log u-(1-u)\log(1-u)$, $\Psi(u)=-(d-1)H(u)-\log((d+1)!)+u(1+x+\eta)+(1-u)((d+1)\log(d+1)-d+\log(e^x-1-x)-(d+1)\log x)$, $U=\max\{\Psi(a),\Psi(2a)\}$.
