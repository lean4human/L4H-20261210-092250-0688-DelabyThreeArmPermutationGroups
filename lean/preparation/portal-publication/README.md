# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Delaby’s Conjecture 7.2 on permutation groups of three-arm trees

## Original statement

    Let $k\ge 1$ and let $c=(c_1,\ldots,c_k)\in\mathbb F_3^k$ satisfy $c_j\ne c_{j+1}$ for $1\le j<k$. Join three paths of length $k$ at a common vertex $o$. For each arm $a\in\mathbb F_3$, give the edge from depth $j-1$ to depth $j$ colour $c_j+a$, using addition in $\mathbb F_3$. For each $i\in\mathbb F_3$, let $\rho_i$ interchange the endpoints of every edge of colour $i$ and fix the other vertices.
    
    Let $n=3k+1$ and $G(c)=\langle\rho_0,\rho_1,\rho_2\rangle\le S_n$. For every such $k$ and $c$, Delaby conjectures that the following classification holds.
    
    - If $k=2$, then $G(c)\cong\mathrm{PSL}_2(7)$. Every proper word of length two lies in the orbit of $(0,1)$ under a global relabelling of the colours.
    - If $k=4$ and $c$ is obtained from $(0,1,2,1)$ by a global relabelling of the colours, then $G(c)\cong\mathrm{PSL}_3(3)$.
    - For every other admissible pair $(k,c)$, the subgroup $G(c)$ equals $A_n$ or $S_n$ on the vertices of the tree.

## Source or original work

    Rémi Delaby, Geometries admitting trialities for the symmetric and alternating groups, arXiv:2607.19230v1 (2026). DOI 10.48550/arXiv.2607.19230. §7, Conjecture 7.2 and the immediately preceding construction and exceptional triples, printed p. 24 (PDF p. 24). §3, printed p. 4, defines the colour involutions.

## Definitions and assumptions

    Let $k\ge 1$ and let $c=(c_1,\ldots,c_k)\in\mathbb F_3^k$ satisfy $c_j\ne c_{j+1}$ for $1\le j<k$. Join three paths of length $k$ at a common vertex $o$. For each arm $a\in\mathbb F_3$, give the edge from depth $j-1$ to depth $j$ colour $c_j+a$, using addition in $\mathbb F_3$. For each $i\in\mathbb F_3$, let $\rho_i$ interchange the endpoints of every edge of colour $i$ and fix the other vertices.
