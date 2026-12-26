# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Initial terms of Shannon’s nearest unused sequence with distinct radicals of adjacent products

## Original statement

    The first $66$ terms of Shannon’s sequence choosing the nearest unused value with a common factor and a new radical of the adjacent product are
    
    $1, 2, 6, 10, 8, 14, 12, 22, 20, 26, 24$  
    $34, 32, 38, 36, 46, 44, 42, 40, 35, 25, 15$  
    $21, 27, 33, 30, 39, 45, 51, 57, 60, 58, 56$  
    $52, 62, 64, 74, 72, 82, 80, 76, 78, 84, 86$  
    $88, 94, 92, 90, 93, 96, 87, 81, 69, 66, 68$  
    $70, 65, 55, 75, 95, 85, 100, 102, 104, 106, 108$

## Source or original work

    Scott R. Shannon gave the initial terms and supplied the longer table.

## Definitions and assumptions

    Start with $a(1)=1$ and $a(2)=2$. Write $\operatorname{rad}(t)$ for the product of the distinct prime divisors of $t$. At step $n\ge3$ put $u=a(n-1)$. Among unused positive integers $x$ with $\gcd(x,u)>1$ and
    $$\operatorname{rad}(xu)\ne\operatorname{rad}(a(j)a(j+1))\quad(1\le j\le n-2),$$
    choose one minimizing $|x-u|$. In a tie choose the smaller integer.
