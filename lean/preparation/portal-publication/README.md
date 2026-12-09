# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do Heisenberg channels and subspace compressions give the same measurement compatibility?

## Original statement

    Fix integers $2\le n<d$ and a finite family $M=\{M_{a\mid x}\}$ of POVMs on $\mathbb{C}^d$. Are the following two conditions equivalent for every such family and every such pair of dimensions?
    
    1. For every isometry $V:\mathbb{C}^n\to\mathbb{C}^d$, the compressed family $\{V^\dagger M_{a\mid x}V\}$ is jointly measurable.
    2. For every Heisenberg channel $\Phi:M_d(\mathbb{C})\to M_n(\mathbb{C})$, the image family $\{\Phi(M_{a\mid x})\}$ is jointly measurable.

## Source or original work

    Roope Uola, Tristan Kraft, Sébastien Designolle, Nikolai Miklin, Armin Tavakoli, Juha-Pekka Pellonpää, Otfried Gühne, and Nicolas Brunner. Quantum measurement incompatibility in subspaces. arXiv:2010.04048v2 (2021). Phys. Rev. A 103, 022203. DOI 10.1103/PhysRevA.103.022203. §III.A, “Incompressible incompatibility,” p. 3, paragraph beginning “It is worth mentioning that one can modify the concept of incompressible incompatibility”. The question asks whether “this provides a strict subset of measurement assemblages that are compatible in every subspace”.

## Definitions and assumptions

    The set $X$ of measurement settings and each outcome set $\Omega_x$ are finite. Each effect $M_{a\mid x}$ is positive semidefinite, with $\sum_{a\in\Omega_x}M_{a\mid x}=I_d$. A family $N=\{N_{a\mid x}\}$ on $\mathbb{C}^n$ is jointly measurable if there is a parent POVM $(G_{\mathbf b})_{\mathbf b\in\prod_{x\in X}\Omega_x}$ satisfying
    $$
    N_{a\mid x}=\sum_{\mathbf b:\,b_x=a}G_{\mathbf b}
    $$
    for every $x$ and $a\in\Omega_x$. An isometry satisfies $V^\dagger V=I_n$. A Heisenberg channel is a complex-linear map with $\Phi(I_d)=I_n$ whose amplification $\Phi\otimes\mathrm{id}_{M_k(\mathbb{C})}$ preserves positive semidefiniteness for every finite auxiliary dimension $k$. Such a map may change the trace.
