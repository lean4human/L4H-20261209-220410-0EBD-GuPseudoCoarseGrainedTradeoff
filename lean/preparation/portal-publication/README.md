# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Jie Gu’s pseudo-coarse-grained dissipation–time conjecture (Eq. 13, strictly positive rates)

## Original statement

    Consider a finite-state, continuous-time Markov relaxation with a time-independent rate matrix. Index the states by $1,\ldots,n$. For $i\ne j$ let $a_{ij}$ be the rate from $j$ to $i$. Define the column generator by $W_{ij}=a_{ij}$ for $i\ne j$ and $W_{jj}=-\sum_{i\ne j}a_{ij}$. Let $u$ be the stationary distribution, $p(t)$ the trajectory, and $\tau$ the elapsed time, with the conditions below.
    
    For a nonempty proper subset $\Omega$ of the states, let
    $$
    x=\sum_{i\in\Omega}p_i(0),\qquad y=\sum_{i\in\Omega}p_i(\tau),\qquad k=-\operatorname{Tr}(W),\qquad s=x+\frac{y-x}{1-e^{-k\tau}}.
    $$
    The two-state comparison process matches the aggregate endpoints $(x,1-x)$ and $(y,1-y)$ and uses the same total rate $k$ and elapsed time $\tau$. Its fitted stationary distribution is $(s,1-s)$. Write $D(v\|w)=\sum_i v_i\log(v_i/w_i)$ with natural logarithms, and $d(z\|s)=D((z,1-z)\|(s,1-s))$.
    
    Is it true, for every such relaxation and every such partition with $0<s<1$, that
    $$
    D(p(0)\|u)-D(p(\tau)\|u)\ \ge\ d(x\|s)-d(y\|s)?
    $$
    The left side is the non-adiabatic entropy production in Eq. (7).

## Source or original work

    Jie Gu, Speed limit, dissipation bound and dissipation-time trade-off in thermal relaxation processes, arXiv:2304.08752v2 (2023), Phys. Rev. E 108, L052103, DOI 10.1103/PhysRevE.108.L052103.

## Definitions and assumptions

    The number of states $n$ is finite. All off-diagonal rates $a_{ij}$ are strictly positive. The vector $u$ has strictly positive entries, $\sum_i u_i=1$, and $Wu=0$. The real vector-valued curve $p$ satisfies $p'(t)=Wp(t)$ at every real $t$. Assume $\tau>0$, that all entries of $p(0)$ and $p(\tau)$ are strictly positive, and that $\sum_i p_i(0)=1$. Both $\Omega$ and its complement are nonempty. The comparison is required when the fitted mass $s$ satisfies $0<s<1$. Detailed balance is not assumed.
