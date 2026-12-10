# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bluhm et al.’s Conjecture 6.10 on the Minimum Compatibility Degree of Four Dichotomic Qubit Measurements

## Original statement

    Let $s_{\mathbb C}(E)$ be the largest $s\in[0,1]$ for which the four noisy measurements are compatible. Let $s_{\mathbb C}(2,4)$ be the minimum of $s_{\mathbb C}(E)$ over all the quadruples $E$ specified above.
    
    Does
    $$
    s_{\mathbb C}(2,4)=\frac{2}{\sqrt{13}}
    $$
    hold? The equality asserts that every such quadruple has compatibility degree at least $2/\sqrt{13}$ and that some quadruple attains this degree.

## Source or original work

    Andreas Bluhm, Eric Evert, Igor Klep, Victor Magron, and Ion Nechita, Inclusion constants for free spectrahedra with applications to quantum incompatibility, arXiv:2512.17706v1 (2025). §6.3, p. 44, Conjecture 6.10. Definitions 2.13 and 2.15–2.16 are in §2.3, pp. 12–13. Theorem 6.9 and Eq. (41) on p. 44 give the upper bound and the measurements that attain it.

## Definitions and assumptions

    Let $E=(E_{i,b})_{i=1,\ldots,4;\ b\in\{0,1\}}$ range over all quadruples of two-outcome POVMs on $\mathbb C^2$. Each $E_{i,b}$ is a positive semidefinite $2\times2$ complex matrix and $E_{i,0}+E_{i,1}=I_2$.
    
    For $s\in[0,1]$, set $E_{i,b}(s)=sE_{i,b}+(1-s)I_2/2$. The four noisy measurements are compatible if there exists one POVM $(J_\varepsilon)_{\varepsilon\in\{0,1\}^4}$ on $\mathbb C^2$ such that
    $$
    E_{i,b}(s)=\sum_{\varepsilon:\,\varepsilon_i=b}J_\varepsilon
    \qquad\text{for every }i,b.
    $$
    In particular, every $J_\varepsilon$ is positive semidefinite and $\sum_\varepsilon J_\varepsilon=I_2$.
