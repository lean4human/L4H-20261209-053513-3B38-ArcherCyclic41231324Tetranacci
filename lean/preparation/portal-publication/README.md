# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Tetranacci conjecture for 4123-avoiding cyclic permutations with 1324-avoiding cycle rotations

## Original statement

    For a single-cycle permutation $\pi$ of $[n]=\{1,\ldots,n\}$, write its one-line form as $\pi(1)\cdots\pi(n)$ and its standard cycle form as $C(\pi)=(1,\pi(1),\ldots,\pi^{n-1}(1))$. Let $A_n^\circ(4123;1324)$ be the set of such permutations whose one-line form avoids $4123$ and for which every cyclic rotation of $C(\pi)$ avoids $1324$. Prove that the following formula holds for every $n\ge 1$.
    $$\bigl|A_n^\circ(4123;1324)\bigr| = U_{n-2} = T_{n+2}.$$

## Source or original work

    Kassie Archer, Ethan Borsh, Jensen Bridges, Christina Graves, and Millie Jeske posed this conjecture in Section 4, p. 15, of Pattern-restricted cyclic permutations with a pattern-restricted cycle form, arXiv:2408.15000v1 (27 August 2024). The paper gives the index as n−2. The initial values stated here specify that indexing.

## Definitions and assumptions

    A word avoids a pattern if it has no subsequence in the same relative order as that pattern. The Tetranacci numbers $T_j$ in the OEIS A000078 convention have $T_0=T_1=T_2=0$, $T_3=1$, and $T_{j+4}=T_{j+3}+T_{j+2}+T_{j+1}+T_j$ for $j\ge 0$. To express the paper’s index $n-2$, use $U_k=T_{k+4}$ for integers $k\ge -1$, so $U_{-1}=U_0=1$, $U_1=2$, and $U_2=4$.
