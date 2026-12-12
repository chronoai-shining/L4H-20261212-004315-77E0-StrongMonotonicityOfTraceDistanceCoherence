# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rana–Parashar–Lewenstein conjecture on strong monotonicity of trace-distance coherence

## Original statement

    For each dimension $n$, let $\mathcal I_n$ be the set of diagonal positive semidefinite matrices of trace one in the chosen basis. For a density matrix $\sigma$ on $\mathbb C^n$, define its trace-distance coherence by
    \[
    C_{\mathrm{tr}}(\sigma)=\min_{\delta\in\mathcal I_n}\|\sigma-\delta\|_1,
    \qquad
    \|X\|_1=\operatorname{Tr}\sqrt{X^\dagger X}.
    \]
    For the state and Kraus family in the assumptions, put
    \[
    p_k=\operatorname{Tr}(K_k\rho K_k^\dagger),\qquad
    \rho_k=p_k^{-1}K_k\rho K_k^\dagger\quad(p_k>0).
    \]
    Does trace-distance coherence satisfy strong monotonicity for every such state and Kraus family?
    \[
    \sum_{k:\,p_k>0}p_k C_{\mathrm{tr}}(\rho_k)\le C_{\mathrm{tr}}(\rho).
    \]

## Source or original work

    Swapan Rana, Preeti Parashar, and Maciej Lewenstein, Trace-distance measure of coherence, Physical Review A, volume 93, article 012110 (2016). The second arXiv version asks the question in Section One on page one and states the general conjecture in Section Two, subsection C, on page four.

## Definitions and assumptions

    Take any positive input dimension $d$ and any density matrix $\rho\in\mathbb C^{d\times d}$, so $\rho\succeq 0$ and $\operatorname{Tr}(\rho)=1$. Take any finite family of Kraus operators $K_k\in\mathbb C^{d_k\times d}$ with positive output dimensions $d_k$, which may vary with $k$. Use the chosen input and output bases. Each $K_k$ is incoherent, meaning that every column has at most one nonzero entry. The family satisfies
    \[
    \sum_k K_k^\dagger K_k=I_d.
    \]
