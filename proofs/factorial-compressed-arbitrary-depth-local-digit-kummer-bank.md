# Arbitrarily deep prescribed local digits in compressed transforms at an actual factorial owner

Companion to factorial-exponential-height-compressed-kummer-banks-1030. This is an exact local lifting result for the genuine compressed transformed integers. It is not a claim that the original factorial row has larger depth.

Fix nonzero c, s=sign(c), F=n!/|c|, fixed prime Kummer exponent ell, fixed positive integer k divisible by ell (k=ell suffices), and fixed 0<alpha<1. Suppose p>n is an actual contact p^h|F+s at depth h>=2. Let integers H>=h and J>=1 satisfy
    (H+J) log p <= n^alpha.
Then, for any prescribed residue z modulo p^J, there is a bank of K>>n^(1−alpha) genuine positive n-rough transformed integers M_i, of log height (a+o(1))n, all satisfying
    M_i ≡ z mod p^J,
and having Kummer rank >=K−1 modulo ell. Here
    a=sum_{m>=1}(1+((m−1) mod k))(1/m−1/(m+1)).
Each M_i arises by a compressed smooth scaling of F whose shifted value is divisible by p^H. In particular choosing z a unit forces exact transformed contact depth H, independently of the actual depth at F. This holds uniformly for growing H,J in the displayed combined-height bound.

Proof. Use compressed baseline F=T0^k G0, retaining v_q(G0) in {1,...,k} for all q<=n. The same fixed-m prime interval summation proves logG0=(a+o)n. Fix alpha<theta<1 and B>0 with B(1−alpha/theta)>1. Choose squarefree smooth u_i as products of floor(B n^alpha/(theta logn)) distinct primes <=n^theta; this bank has log cardinality >=(B(1−alpha/theta)+o)n^alpha and log u_i<=B n^alpha. Reserve one extra exponent of T0 at each q<=n^theta to give F=T^k G with logG=(a+o)n and G/u_i^k divisible by every prime <=n, as in the companion. This is possible since those q have factorial valuation tending uniformly to infinity.

Pigeonhole the u_i modulo p^(H+J), all p-units. The size bound gives one class v containing exp(const n^alpha) distinct members. Let rho be the unique p-adic root in 1+p Z_p of
    rho^k=(-s+p^H z)/F,
where z is any integral representative of the requested residue. The quotient is 1 modulo p^h (H>=h, F≡−s modp^h) and k a p-unit for large n; ordinary Hensel at 1 supplies the root, with rho≡1 modp^h. Its residue modulo p^(H+J) depends only on the specified z modp^J. Choose d as the least positive representative of T v rho modulo p^(H+J); it is a p-unit and logd<=n^alpha. Set
    M_i=[d^k G/u_i^k+s]/p^H.
Every numerator is an integer and it is congruent to p^H z modp^(H+J), by d≡T v rho and F=T^k G. Thus these are genuine transformed quotients with exactly the requested local digits. They are positive since G has log(a+o)n and d,u_i,p^H have logs O(n^alpha)=o(n). Uniformly log M_i=(a+o)n. The retained valuation margin gives M_i≡s/p^H at every prime q<=n, so n-roughness holds.

Use K=floor(logG/(100 (ell+k)^2 L)) where L=(B+2)n^alpha bounds log d, log u_i and log n. The constant-denominator Kummer proof in the compressed-bank companion works with this fixed exponent k divisible by ell, and denominator p^H in place of p^h: for a relation with t=sum e_i≡0 mod ell, the denominator p^(Ht) product u_i^(k e_i) is an ell-th power. The polynomial product in G has distinct root multiplicities below ell, and the same Cauchy/Taylor coefficient bound gives contradiction, hence rank>=K−1. This proves the claim. For ell=2, c<0 and even H, odd relations are again nonsquare mod3 and rank is full.

## Exact linkage limitation to ordinary factorial rows

A smooth-scaled transform G d^k/u_i^k=F(d/(Tu_i))^k is not in general a factorial. If it also equaled m!/|c| for a different physical row 1<=m<p, with the same signed shift and a preserved p^h contact, then n!/m! would be a rational kth power (k>=2). Erdős–Selfridge's product theorem excludes a product of at least two consecutive positive integers being a perfect power. If the two rows are adjacent, their larger-to-smaller factorial ratio is one integer in (1,p), and since both normalized factorial residues equal −s modp^h, that integer would have to equal 1 modp^h, impossible. Thus the transformed family cannot be interpreted as distinct same-shift genuine factorial contacts. A new linkage is essential for any fixed-shift squarefree-infinitude conclusion.
