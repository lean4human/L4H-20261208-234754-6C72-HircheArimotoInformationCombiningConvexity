# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Arimoto information combining convexity and concavity (Hirche, Conjecture IV.6)

## Original statement

    For real $\alpha>0$, $\alpha\ne1$, define
    $$k_\alpha^A(p)=(p^\alpha+(1-p)^\alpha)^{1/\alpha},\qquad 0\le p\le\tfrac12,$$
    and let $\delta_\alpha=2^{(1-\alpha)/\alpha}$ and $I_\alpha=[\min(1,\delta_\alpha),\max(1,\delta_\alpha)]$. Let $(k_\alpha^A)^{-1}$ be the inverse of $k_\alpha^A$ on this probability half interval, and let $p\star q=p(1-q)+(1-p)q$. Set
    $$G_\alpha(x,y)=k_\alpha^A\bigl((k_\alpha^A)^{-1}(x)\star(k_\alpha^A)^{-1}(y)\bigr),\qquad x,y\in I_\alpha.$$
    Prove that there exists a real $\hat\alpha$ with $1<\hat\alpha<1.5783$ such that
    
    - for every real $0<\alpha<1$ and every fixed $y\in I_\alpha$, $x\mapsto G_\alpha(x,y)$ is convex on $I_\alpha$;
    - for every real $1<\alpha\le\hat\alpha$ and every fixed $y\in I_\alpha$, $x\mapsto G_\alpha(x,y)$ is concave on $I_\alpha$.
    
    By symmetry, these conditions also hold in $y$ for every fixed $x\in I_\alpha$.

## Source or original work

    Christoph Hirche, Rényi Bounds on Information Combining, arXiv:2004.14408v1 (29 April 2020), ISIT 2020, DOI 10.1109/ISIT44484.2020.9174256. §IV-A, Conjecture IV.6, Eq. (47), PDF p. 6. Definitions (10), (23), (24) and separate curvature in Theorems IV.1–IV.2, pp. 2–4.

## Definitions and assumptions

    All orders and powers are real. For each permitted order the coordinate is continuous and strictly monotone on $[0,1/2]$, with endpoint values $1$ and $\delta_\alpha$, so the unique inverse branch has domain $I_\alpha$. Convexity and concavity mean the ordinary weak two-point inequalities on the entire closed interval, including its endpoints and every fixed second coordinate. The two-variable combining function is symmetric because binary convolution is commutative. The conjecture asks for one existential threshold, and the second range includes that threshold.
