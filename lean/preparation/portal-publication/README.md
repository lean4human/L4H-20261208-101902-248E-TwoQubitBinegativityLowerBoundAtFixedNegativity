# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Girard and Gour’s two-qubit binegativity lower bound at fixed negativity

## Original statement

    For a two-qubit density matrix $\sigma$, let $\Gamma$ denote partial transposition on the second qubit and $X_-$ the positive semidefinite negative part of a Hermitian matrix $X$. Define the negativity and binegativity by
    $$
    N(\sigma)=2\operatorname{Tr}[(\sigma^\Gamma)_-],\qquad
    N_2(\sigma)=\operatorname{Tr}[(\sigma^\Gamma)_-]+2\operatorname{Tr}[(((\sigma^\Gamma)_-)^\Gamma)_-].
    $$
    Set $\nu=N(\sigma)$ and $c_\nu=\sqrt{2\nu(\nu+1)}-\nu$. Girard and Gour conjecture in Eq. (8) that every two-qubit density matrix satisfies
    $$
    \frac{\nu}{2}\left(1+\frac{c_\nu}{\sqrt{(1-c_\nu)^2+c_\nu^2}}\right)\le N_2(\sigma).
    $$

## Source or original work

    Mark W. Girard and Gilad Gour, The binegativity of two qubits, arXiv:1701.02724v3 [quant-ph], 10 February 2017. DOI 10.48550/arXiv.1701.02724. “Properties of and bounds for the binegativity,” printed pp. 2–3, paragraph introducing Eq. (8), the displayed inequality on p. 3, and the definition of its parameter immediately below. The definitions appear on p. 1, including Eq. (1).

## Definitions and assumptions

    The matrix $\sigma\in M_4(\mathbb{C})$ acts on $\mathbb{C}^2\otimes\mathbb{C}^2$ and is positive semidefinite with trace one. In the computational basis, $(\sigma^\Gamma)_{(i,j),(k,l)}=\sigma_{(i,l),(k,j)}$. The negative part is $X_-=\sum_a\max\{-\lambda_a,0\}P_a$ where $\lambda_a$ are the eigenvalues of $X$ and $P_a$ are the corresponding spectral projections. All two-qubit states, including those with $N(\sigma)=0$, are included.
