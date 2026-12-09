# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Surjectivity of the Delgado–Süer–Yeşil symmetrization of almost symmetric numerical semigroups

## Original statement

    Let $\Phi$ be the symmetrization of Theorem 4.2. For a proper almost symmetric numerical semigroup $S$, delete from its Young diagram the rows whose original labels are in $\operatorname{PF}(S)\setminus\{F(S)\}$, then let $\Phi(S)$ be the numerical set corresponding to the resulting diagram.
    
    Does every proper symmetric numerical set $T$ have a proper almost symmetric numerical semigroup $S$ with $\Phi(S)=T$?

## Source or original work

    Manuel Delgado, Meral Süer and Mehmet Yeşil, A Symmetrization for Almost Symmetric Numerical Semigroups, arXiv:2611.14268v1 (2026). §5, “Experimental Results”, final paragraph on printed p. 9, beginning “Taken together”. The row deletion is defined in Theorem 4.2, p. 7.

## Definitions and assumptions

    A proper numerical set $U$ is a cofinite subset of $\mathbb N_0$ containing $0$ with a nonempty gap set $G(U)=\mathbb N_0\setminus U$. Write $F(U)=\max G(U)$ and $g(U)=|G(U)|$. A gap $f$ is in $\operatorname{PF}(U)$ if $f+s\in U$ for every positive $s\in U$. The source $S$ is closed under addition and satisfies $2g(S)=F(S)+|\operatorname{PF}(S)|$. For the target $T$, exactly one of $a$ and $F(T)-a$ belongs to $T$ for each integer $0\le a\le F(T)$. The target class includes sets that fail additive closure.
    
    For $D=\operatorname{PF}(S)\setminus\{F(S)\}$, a retained row with original gap label $r\in G(S)\setminus D$ has new gap label $r-|\{d\in D:d<r\}|$. These new labels form the complete gap set of $\Phi(S)$.
