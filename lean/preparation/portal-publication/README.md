# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Staging test of a criterion for accumulation points of finite group Gauss values

## Original statement

    For each finite group $G$ put $f(G)=|G|^{-1}\sum_{H\le G}|\operatorname{Aut}(H)|$ and let $I$ be the set of all such values. For each real $x\ge1$ define $d(x)=\inf\{|x-y|:y\in I,\ y\ne x\}$. Use the finite sums defined below. Prove
    $$
    \lim_{N\to\infty} F_N(x)^{1/N}=\frac{1}{1+d(x)^2}
    $$
    and prove that this limit equals one if and only if $x$ is an accumulation point of $I$. This specifies the full set by a pointwise analytic criterion. No finite decision procedure or rate of convergence is claimed.

## Source or original work

    Marius Tărnăuceanu. On some problems regarding a group-theoretical generalization of the Gauss formula. arXiv 2611.34371v1 (2026). Page 10, Remark 3.4, main clause of the final sentence. The pointwise criterion is from the subsequent note at https://github.com/lean4human/problems-problems/issues/32#issuecomment-8287017828

## Definitions and assumptions

    Include both the trivial subgroup and $G$ itself. Use the full automorphism group of each subgroup. An accumulation point means that for every $\varepsilon>0$ there is $y\in I$ with $0<|y-x|<\varepsilon$.
    
    For every integer $n\ge1$ put $D_n=\{0,\ldots,n-1\}$. Let $T_n$ consist of the tables $b:D_n\times D_n\to D_n$ whose rows and columns are permutations and which satisfy $b(b(i,j),k)=b(i,b(j,k))$ for all indices. For each such table count the vectors $g$ of length $n$ whose entries are in $D_n$ or blank and satisfy all of the following conditions. Call the count $s_b$.
    
    1. At least one entry is nonblank.
    2. The set of nonblank positions equals the set of nonblank values.
    3. If $g_i=a$ and $g_j=c$ are both nonblank then $g_{b(i,j)}=b(a,c)$.
    
    Put $u_b(x)=(x-s_b/n)^2$. For every integer $N\ge1$ use
    $$
    F_N(x)=\sum_{n=1}^N\frac{1}{2^n n^{n^2}}\sum_{b\in T_n}\frac{u_b(x)}{(1+u_b(x))^N}.
    $$
