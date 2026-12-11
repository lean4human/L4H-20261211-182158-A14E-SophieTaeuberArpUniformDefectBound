# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the Sophie Taeuber-Arp defect uniformly bounded?

## Original statement

    For each positive integer $n$, let $\operatorname{hex}(n)$ be the regular hexagon of side length $n$ whose sides lie on lines of the unit triangular lattice. An admissible partition of $\operatorname{hex}(n)$ is a finite family of at least two nonempty convex unions of unit lattice triangles, called convex polyiamonds. The pieces have pairwise disjoint interiors, cover the hexagon, and are pairwise noncongruent under Euclidean plane isometries.
    
    Measure each piece's area by its number of unit triangles. The defect is the largest piece area minus the smallest. The Sophie Taeuber-Arp number $S_{\triangle}(n)$ is the minimum defect over all admissible partitions of $\operatorname{hex}(n)$.
    
    Does there exist a single nonnegative integer $C$ such that $S_{\triangle}(n)\le C$ for every integer $n\ge 1$? In terms of partitions, the same bound $C$ must be attained or improved upon by some admissible partition at every side length. The number of pieces may depend on $n$.

## Source or original work

    Érika Roldán. The Sophie Taeuber-Arp Problem: Partitioning Hexagons into Non-Congruent Convex Polyiamonds. arXiv preprint, December 2026, version one. Section Ten, Question Ten dot Two, page thirty-five.

## Definitions and assumptions

    The lattice lines run in directions $0^\circ$, $60^\circ$, and $120^\circ$. Pieces may share boundary points. The congruence test includes reflections.
