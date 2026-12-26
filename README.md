# Initial terms of Shannon’s nearest unused sequence with distinct radicals of adjacent products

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Scott R. Shannon on choosing the nearest unused integer with a new radical of an adjacent product

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A394/A394421.seq

Paper 6b2f0c7e261a73f3bc59e138 / 3 / root

SHA-256: 59777a88d0fa925e84e76c3cbed73a50f06ca32f3cf5a291bec1d283f5289784

Scott R. Shannon, OEIS A394421, revision eight, lines two through five, the sixty six initial terms and their rule.

%S A394421 1,2,6,10,8,14,12,22,20,26,24,34,32,38,36,46,44,42,40,35,25,15,21,27,
%T A394421 33,30,39,45,51,57,60,58,56,52,62,64,74,72,82,80,76,78,84,86,88,94,92,
%U A394421 90,93,96,87,81,69,66,68,70,65,55,75,95,85,100,102,104,106,108
%N A394421 a(1) = 1, a(2) = 2; for n > 2, a(n) is an unused number that is as close as possible to a(n-1), shares a factor with a(n-1), and rad(a(n)*a(n-1)) has not previously occurred as the rad value of the product of adjacent terms, where rad(k) = A007947(k). If two such numbers exist then the smaller is chosen.
