# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mamede–Santos–Soares conjecture on singleton commutation classes of permutations

## Original statement

    For every integer $n\ge 1$ and every permutation $\sigma\in S_{n+1}$, let $R_{\bullet}(\sigma)$ be the set of reduced words for $\sigma$ whose commutation classes each consist of just that word. Prove that
    
    $$|R_{\bullet}(\sigma)|\in\{0,1,2,4\}.$$

## Source or original work

    Ricardo Mamede, José Luis Santos, and Diogo Soares. Maximum number of one-element commutation classes of a permutation. arXiv:2601.09395v1 (2026). Section 5, Conjecture 5.1, p. 17.

## Definitions and assumptions

    Use the adjacent transpositions $s_i=(i,i+1)$ for $1\le i\le n$ on $\{1,\ldots,n+1\}$, with permutation composition read from right to left. A reduced word for $\sigma$ is a shortest word in these generators whose product is $\sigma$. Two reduced words are in the same commutation class if a finite sequence of swaps of consecutive letters $s_i,s_j$ with $|i-j|>1$ transforms one into the other. The empty word is the unique reduced word for the identity permutation.
