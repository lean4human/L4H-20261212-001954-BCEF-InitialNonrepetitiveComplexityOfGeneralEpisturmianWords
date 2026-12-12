# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Initial nonrepetitive complexity of general episturmian words

## Original statement

    Characterize the initial nonrepetitive complexity of every aperiodic episturmian word $t$ over a finite alphabet $A$, for each positive integer $n$. For zero-based indices, write $F_i=t_i t_{i+1}\cdots t_{i+n-1}$ for the length-$n$ factor at position $i$. The value $\operatorname{inrc}(t,n)$ is the first position $m$ at which $F_m$ repeats an earlier factor. In other words,
    $$
    \operatorname{inrc}(t,n)=m \quad\Longleftrightarrow\quad
    \bigl(\forall\,0\le i<j<m,\ F_i\ne F_j\bigr)
    \ \text{and}\ 
    \bigl(\exists\,0\le i<m,\ F_i=F_m\bigr).
    $$
    
    Give an explicit formula or structural case distinction that determines this value from the directive word and intercept data of $t$, and prove its correctness across the full class. The Lean target represents the characterization by a uniform rule on finite prefixes of the directive letters and the corresponding desubstitution bits, together with the length $n$ and the alphabet size. A rule may request a longer prefix. For each valid input word and each positive length it must give a value on some finite prefix, and every value it gives must satisfy the displayed criterion. The mathematical solution should supply the rule and derive its cases from the directive and intercept data.

## Source or original work

    Jarkko Peltomäki. Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents. European Journal of Combinatorics, volume 118, article 103942, 2024. Section Eight, Problem Eight dot One, page forty-five.

## Definitions and assumptions

    Let $A$ be a finite alphabet and $\Delta=y_0y_1\cdots$ any infinite directive word on $A$. Start with $u_0=\varepsilon$ and let $u_{k+1}$ be the shortest palindrome with prefix $u_k y_k$. Write $c_\Delta$ for the infinite word having all the $u_k$ as prefixes. The word $t$ is episturmian with directive word $\Delta$ when $t$ and $c_\Delta$ have the same set of finite contiguous factors. Assume that $t$ is aperiodic, meaning that there are no integers $N\ge 0$ and $p>0$ with $t_{j+p}=t_j$ for every $j\ge N$. The directive word may be regular or nonregular.
    
    For a letter $a$, let the morphism $L_a$ send $a$ to $a$ and every other letter $x$ to $ax$. Let $T$ delete the first letter of an infinite word. In the paper's desubstitution, $t^{(0)}=t$ and $t^{(k)}=T^{b_k}L_{y_k}(t^{(k+1)})$, where $t^{(k)}$ has directive word $y_k y_{k+1}\cdots$, and $b_k\in\{0,1\}$ is zero exactly when the first letter of $t^{(k)}$ is $y_k$. The intercept digit for a maximal run of equal directive letters counts the ones among the bits in that run.
