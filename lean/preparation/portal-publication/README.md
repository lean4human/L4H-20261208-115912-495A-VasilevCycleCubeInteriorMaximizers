# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilev’s maximizer classification for the cube of a cycle in the interior size range

## Original statement

    Let $C_n^3$ be the cube of the cycle with vertex set $\mathbb{Z}/n\mathbb{Z}$. Two distinct vertices are adjacent when their distance along the shorter arc of the cycle is at most three. For a vertex set $U$, write $e(U)$ for the number of undirected edges with both endpoints in $U$.
    
    For every $n\ge 8$ and $4\le k\le n-4$, determine the maximum of $e(U)$ over $k$-vertex sets and classify all maximizers. Is the maximum $3k-6$, attained at every such size, with exactly the following equality cases?
    
    - For $n\ge 9$, $U$ consists of $k$ cyclically consecutive vertices.
    - For $n=8$, necessarily $k=4$, and $U$ contains exactly one vertex from each antipodal pair $\{x,x+4\}$, with addition modulo $8$.

## Source or original work

    Kristiyan Vasilev, The edge-isoperimetric inequality for powers of cycles, arXiv:2601.06912v1 (11 January 2026). arXiv:2601.06912v1, §1, p. 2, the paragraph beginning “Note that Theorem 1 does not provide the classification of maximizers”, after Theorem 1 (p. 1). This target specializes Vasilev’s general classification question to power three and the indicated size range.

## Definitions and assumptions

    $n$ and $k$ are integers with $n\ge 8$ and $4\le k\le n-4$. All vertex addition is modulo $n$, so a cyclic interval may wrap around $0$.
