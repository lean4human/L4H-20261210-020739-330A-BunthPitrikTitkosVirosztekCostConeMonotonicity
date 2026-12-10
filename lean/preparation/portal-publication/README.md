# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite-order monotonicity of quantum transport cost cones (Bunth–Pitrik–Titkos–Virosztek Conjecture 9)

## Original statement

    Let \(\mathcal H\) be a complex Hilbert space and \(\mathcal H^*\) its Hilbert space dual. For a finite set \(\mathcal A\) of self-adjoint observables on \(\mathcal H\) with finite spectrum and for a finite real exponent \(r>0\), set
    $$
    C_{\mathcal A,r}=\sum_{A\in\mathcal A}\bigl|A\otimes I^{\mathsf T}-I\otimes A^{\mathsf T}\bigr|^r,
    \qquad
    \mathbf C_r(\mathcal H)=\{C_{\mathcal A,r}:\mathcal A\text{ is such a finite set}\}.
    $$
    Here \(\mathsf T\) denotes the transpose acting on \(\mathcal H^*\), and the absolute value and power are taken by spectral functional calculus. In particular, if \(P_x\) is the spectral projection of \(A\) at \(x\in\sigma(A)\), the summand for \(A\) is \(\sum_{x,y\in\sigma(A)} |x-y|^r P_x\otimes P_y^{\mathsf T}\).
    
    Prove that for every \(\mathcal H\) and all finite real exponents \(0<p\le q\),
    $$
    \mathbf C_p(\mathcal H)\subseteq \mathbf C_q(\mathcal H).
    $$

## Source or original work

    Gergely Bunth, József Pitrik, Tamás Titkos, and Dániel Virosztek, “Wasserstein distances and divergences of order p by quantum channels,” arXiv:2501.08066v3 (27 April 2026). §4, p. 13, Conjecture 9, Eq. (48), finite-order case \(0<p\le p^\prime<\infty\).

## Definitions and assumptions

    The observables are self-adjoint and have finite spectrum, hence they are bounded. Lean uses finite lists and records the spectral sum in the algebraic tensor product of bounded operator spaces. Applying transpose to the second factor and representing the tensors on the Hilbert tensor product gives the paper’s cost operators. Scalar shifts allow repeated observables to be represented by distinct ones with the same costs. The target allows any complex Hilbert space, extending the separable case stated in the paper.
