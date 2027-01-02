# Actual cube-free kernels of fixed binary exponential sequences via the cubic large sieve

2 January 2027. Unconditional strengthening of the ordinary character-large-sieve bound at every fixed depth divisible by three. No squarefree-infinitude or novelty-priority claim.

## Statement

Fix integers b>d>=1, a>0, c!=0. Write u_n=a b^n+c d^n>0 for large n and write u_n=T_n z_n^3 with T_n positive cube-free. Put beta0=15/(32 sqrt(e)). For every fixed
    0<gamma<5/(2+3 beta0)=1.7525...,
T_n>n^gamma for relative density one of both integer and prime exponents. In the special case of an actual prime root u_n=A p^3 with 1<=A<=n^gamma, the exceptional count in [X,2X] is O(X^(1-kappa)) for some kappa>0. Both conclusions remain valid for any fixed depth divisible by three, replacing T_n by the maximal-power-free cofactor and p^3 by p^m. In particular b^n+c is covered.

## 1. Sieve palette

Choose 1<alpha<1/beta0 with gamma(2/5+3/(5alpha))<1, and beta0<beta<1/alpha. Put Q=(log X)^alpha, B=(2X)^gamma. Use the fixed-modulus shifted smooth-prime theorem of Jha, Nath and Tron, Theorem 5.1 (primary PDF https://www.impan.pl/shop/en/publication/transaction/download/product/116623#page=12), which provides at least t>>Q/(log Q)^C primes Q<q<=2Q, q=1 mod 3, for which every prime divisor of q-1 is <=Q^beta. Discard q dividing 3abcd. The common exponent modulus
    M=prod_(ell prime, ell<=Q^beta) ell^floor(log(2Q)/log ell)
is divisible by every q-1, and log M=O_beta(Q^beta)=o(log X). Thus residue classes n mod M freeze u_n mod every q.

Call a class good when u_n is nonzero modulo at least t/4 palette primes. Two bad-zero exponents share at least t/2 zero primes; after subtracting and cancelling fixed units, the product of these distinct primes divides b^h-d^h for h their positive gap. Its magnitude is less than b^h. Hence bad-zero exponents have mutual gap >>t log Q, and O(X/(t log Q)+1)=o(X/log X) such exponents occur. This suffices for both integer and prime relative density. For an actual prime mth root with polynomial-size cofactor A the root p is exponentially large, hence >2Q. Each zero prime divides A, and there are at most log B/log Q=o(t) of these. Consequently every such row belongs to a good class.

## 2. Cubic characters

For a fixed good class retain its >=t/4 nonzero palette primes. Choose at each retained q one primitive Dirichlet character chi_q of exact order three. For all actual T_n in this class chi_q(T_n)=chi_q(u_n); subsequent counting allows every T<=B satisfying these character equalities. All such T are coprime to all retained q.

Uniquely write the cube-free T as A_1 A_2^2 where A_1,A_2 are squarefree and mutually coprime. Fix A_2<=sqrt B and split A_1=3^e v, e in {0,1}, v squarefree coprime to 3, with v<=Y=B/A_2^2. If the fixed A_2 is not coprime to all retained q it admits no candidates. Otherwise each chi_q(v) is fixed and nonzero, since chi_q(3)^e chi_q(A_2)^2 is an invertible known complex number. For each squarefree product D' of retained q, the product chi_(D') is a primitive cubic Dirichlet character of conductor D'. Every such character sum over a candidate set S of distinct v-values has absolute value |S|.

Use Baier and Young, Mean values with cubic characters, J. Number Theory 130 (2010), 879-903, Theorem 1.4, https://arxiv.org/pdf/0804.2233. One term in their cubic Dirichlet large-sieve bound is
    sum_(D'<q bound D; primitive chi mod D', chi^3=1)
       |sum_(v<=Y, squarefree, (v,3)=1) c_v chi(v)|^2
       <<_eta (DY)^eta (D^(5/3)+Y) sum_v |c_v|^2,
up to harmless logarithmic factors from dyadic intervals in q and v. To see the cumulative version explicitly, split both variables into dyadic intervals and apply Cauchy-Schwarz to the sum over v-intervals, then sum over q-intervals; each term has upper bound no larger than the displayed global size. Conductor 1, if included, is harmless since its single squared sum is at most Y sum |c_v|^2. The original theorem has other potentially useful terms, not needed here.

Take D=Y^(3/5) and k=floor(log D/log(2Q)). Every product of k retained primes is <=D; for k>=1 their number is binom(floor(t/4),k). Uniformly for 1<=Y<=B,
    binom(floor(t/4),k) >= Y^((3/5)(1-1/alpha)) X^(-o(1)).
Indeed k<=O(log X/log log X), t/k tends to infinity uniformly for k>=1, and log(t/(4k))>=(alpha-1)log log X-O(log log log X). The loss from flooring k is O(log log X), and all other error terms in the logarithm are o(log X), uniformly in Y. If k=0, log Y=O(log log X) and the same bound with cardinality one follows. Equivalently skip the sieve when k=0 and use |S|<=Y, which is sufficient within X^o(1).

Apply the above inequality to c_v=1_(v in S). Each of these distinct conductors contributes |S|^2. If S is nonempty, division by |S| proves, uniformly in A_2,e and the good class,
    |S| << Y^lambda X^(2 gamma eta + o(1)),
    lambda=2/5+3/(5alpha).
Here D^(5/3)=Y, and the harmless dyadic factors are absorbed into X^o(1). Since alpha<1/beta0<6, lambda>1/2. Summing over A_2 and both e bounds the total number of cube-free T<=B in the class by
    2 X^(2 gamma eta+o(1)) B^lambda sum_(A_2>=1) A_2^(-2lambda)
    << X^(gamma lambda+2 gamma eta+o(1)).
The sum converges because 2lambda>1. Choose eta>0 sufficiently small that gamma lambda+2 gamma eta<1. This yields a uniform power-saving candidate count. The splitting into squarefree factors is necessary; applying the cubic large sieve directly to arbitrary cube-free v would not justify the bound.

## 3. Actual multiplicity

Fix T<=B. For n=3k+s, 0<=s<3, let xi=(T^2 a b^s)^(1/3) and zeta a primitive cubic root of unity. In the degree-at-most-six field K=Q(xi,zeta), put U_j=T z_n-zeta^j xi b^k. Their product is T^2 c d^n, nonzero. They are algebraic integers, hence S-units for S consisting of archimedean places and those above rational primes dividing 3Tabcd. The difference U_1-U_0=(1-zeta)xi b^k is also an S-unit. Thus
    U_1/(U_1-U_0) - U_0/(U_1-U_0)=1
is a nondegenerate two-variable unit equation. The uniform Evertse-Schlickewei-Schmidt bound (Annals 155 (2002), Theorem 1.1, https://annals.math.princeton.edu/2002/155-3/p04) gives exp(O(1+omega(T))) possibilities, since the field degree is bounded and |S|=O(1+omega(T)). Each determines z_n/b^k exactly; then
    T (z_n/b^k)^3-a b^s=c d^s (d/b)^(3k)
determines k uniquely, since b>d. This is X^o(1) exponents uniformly in T<=B, using the maximal order of omega(T).

Summing over M=X^o(1) classes, the good exponents with T_n<=B number O(X^(1-kappa)). Combined with the bad-zero bound in section 1 this proves the density-one claim; the prime-root case needs no bad-zero exceptions because any such row is good. Finally if m is divisible by 3, the exponent of every prime in the cube-free kernel is the remainder of its exponent in the m-power-free kernel modulo 3. Therefore the latter cofactor is at least T_n, and an actual relation u_n=A p^m has T_n<=A. This proves the stated extension.

## Scope

The upper exponent 5/(2+3 beta0) comes from allowing alpha approach 1/beta0. The result controls genuinely small cofactors of fixed shifted-power and arbitrary two-exponential sequences, not arbitrary repeated prime factors. No solution of Erdős 1102 follows. The larger quadratic large-sieve exponent at even depth is a separate theorem; this cubic argument addresses odd depths divisible by three.