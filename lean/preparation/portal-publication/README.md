# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bera, Sarbicki and Chruściński’s fourth conjecture on rank-one subtraction

## Original statement

    For every pair of integers $n,k$ with $1\le k<n$ and $d=\gcd(n,k)\ge 2$, the positive map $\tau_{n,k}$ is known to be nonoptimal. The conjecture asserts that for every such pair there exist complex coefficients $\alpha_1,\ldots,\alpha_{d-1}$ with $\sum_{r=1}^{d-1}|\alpha_r|^2=1$ and a real subtraction parameter $\lambda_v$ with $0\le\lambda_v\le n-k$. For
    $$
    v=\sum_{r=1}^{d-1}\alpha_r v_r,
    $$
    the term $\lambda_v H_v$ is completely positive and the residual map $\tau_{n,k}-\lambda_v H_v$ is optimal. The subtraction parameter may depend on the chosen coefficients.

## Source or original work

    Anindita Bera, Gniewomir Sarbicki and Dariusz Chruściński, Optimizing positive maps in the matrix algebra, arXiv preprint, first version, 2023. Page ten, conclusions, Conjecture Four. The introduction on pages one and two defines optimality, the map and the subtraction in Equations Three through Eight.

## Definitions and assumptions

    Work in the algebra $M_n(\mathbb C)$ of complex matrices. Write $X\succeq0$ for positive semidefiniteness and let $\varepsilon$ keep the diagonal entries and zero the off-diagonal entries. In the standard basis indexed from zero, let $Se_j=e_{j+1\bmod n}$. The maps and Fourier vectors are defined by
    $$
    \tau_{n,k}(X)=(n-k)\varepsilon(X)+\sum_{i=1}^k\varepsilon\bigl(S^iX(S^i)^*\bigr)-X,\qquad
    (v_r)_j=\frac{1}{\sqrt n}\exp\!\left(\frac{2\pi\mathrm{i}rj}{d}\right),
    $$
    where $1\le r\le d-1$ and $0\le j\le n-1$. The $v_r$ are orthonormal. For the resulting unit vector $v$, the projection is $vv^*$ and $H_v(X)=(vv^*)\circ X$, where $\circ$ denotes the entrywise product.
    
    A complex-linear map is positive if it preserves positive semidefiniteness. It is completely positive if for every integer $m\ge1$ its amplification $\mathrm{id}_{M_m(\mathbb C)}\otimes\Phi$, which applies $\Phi$ to each block, is positive. A positive map $\Phi$ is optimal if every completely positive map $\Psi$ for which $\Phi-\Psi$ is positive is the zero map.

## Source attribution

Authors: Anindita Bera, Gniewomir Sarbicki, Dariusz Chruściński

Location: Page ten, conclusions, Conjecture Four. The introduction on pages one and two defines optimality, the map and the subtraction in Equations Three through Eight.

Bera, Sarbicki and Chruściński proposed the rank-one optimization in this preprint. The introduction credits their earlier paper, listed as reference thirty-one, for the nonoptimality of the original map when the greatest common divisor exceeds one.

Previous manuscript commit: `dea5fc3c301d8f685b3ff55e90af2268cf6f0ffe`

## 中文题面

对任意满足 $1\le k<n$ 且 $d=\gcd(n,k)\ge 2$ 的整数 $n,k$，正映射 $\tau_{n,k}$ 已知并非最优。原猜想断言，对每一组这样的参数，存在复系数 $\alpha_1,\ldots,\alpha_{d-1}$ 满足 $\sum_{r=1}^{d-1}|\alpha_r|^2=1$，以及实减除参数 $\lambda_v$ 满足 $0\le\lambda_v\le n-k$。令
$$
v=\sum_{r=1}^{d-1}\alpha_r v_r,
$$
则减除项 $\lambda_v H_v$ 完全正，且余映射 $\tau_{n,k}-\lambda_v H_v$ 最优。减除参数可以依赖所选系数。
