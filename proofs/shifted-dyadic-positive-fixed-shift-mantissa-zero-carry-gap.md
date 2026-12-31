# Compressed mantissa square-owner gap for every fixed positive dyadic shift

The +3 exact-zero branch proof extends to every fixed positive odd integer c, including c=1. For actual p²|2^n+c, p∤2c, write
 up=v2^k+t
with u,v positive coprime integers, p∤v, t≠0, m=ceil(n/k)≥2, s=mk−n∈[0,k−1]. Set M=(-t)^m+c v^m2^s and W=M/p+mu(-t)^{m−1}. Binomial expansion gives W∈pZ. Then W≠0 for every odd m. More generally, for each fixed c, W=0 occurs only at an effectively finite set of n, and if m>max(c/2,1+log_3 c,2), then W=0 requires n even.

## Zero branch proof

Assume W=0. Then
 (-t)^{m−1}(mup−t)=−c v^m2^s.
The second factor is positive, forcing t>0 and m even. Also gcd(v,t)=1 since gcd(u,v)=1 and p∤v. Reducing modulo v gives v|m−1, as up≡t modv. Hence v is odd.

Since 2^s≤2^{k−1}=(up−t)/(2v) and mup−t=m(up−t)+(m−1)t≥m(up−t), we obtain
 (t/v)^{m−1}≤c/(2m).                               (1)
In particular t≤max(1,c) v≤max(1,c) m. Moreover
 t^{m−1}[m v2^k+(m−1)t]=c v^m2^s.
Because k>s, this forces 2^s|(m−1)t^m. Therefore for bounded m, v,t,s are effectively bounded (t positive), and then the above equality bounds 2^k effectively. This handles all bounded-m possibilities, with no appeal to logs.

Now take m>max(c/2,1+log_3 c,2). By (1) we have t<v, so v≥3. The same equality and gcd(t,v)=1 show t^{m−1}|c·2^s. Since each odd prime dividing t would contribute ≥3^{m−1}>c to the odd part, t=2^j. Then j<k, since otherwise the left valuation at 2 is at least j(m−1)≥k, whereas c v^m is odd and s<k. Substitute t=2^j:
 2^{jm}[m v2^{k−j}+m−1]=c v^m2^s.
The bracket is odd, so s=jm. With K=k−j≥1 and w=(m−1)/v odd positive, we have
 n=mK,    c v^{m−1}−w=m2^K.                       (2)
This implies n even. For fixed c≥1, v≥3, and large m, the first term dominates w and gives K≫m. On the other hand the same Yu p-adic logarithm theorem as the +3 note, applied to the 2-adic units v and c/w in Q(ζ₃), gives
 K+v_2(m)=v_2(c v^{m−1}/w−1) ≪_c (log(3m))³.
The form is nonzero by (2); variable heights ≤log(cm) and exponents ≤m. Contradiction for effectively large m. Thus all zero-branch m are effectively bounded, and the bounded-m argument gives effectively finitely many n.

## Uniform square-carry bound and high owner gap

For sufficiently large n (depending only on c), W≠0 and |W|≥p. Under the natural |t|≤up, triangle inequality and 2^s≤(up−t)/(2v) yield
 p≤u[(m+1)|t|^{m−1}+c v^{m−1}]≤(m+1+c)H^m,
where H=max(u,v,|t|). In the subexponential owner regime L=log p, log n=o(L), L=o(n), the exact asymptotic argument of the +3 note applies, giving uniformly
 log H≥(1−o(1)) L²/(n log2).
The same bound reduces positive even c to its odd part after shifting n by v_2(c), since p is odd and n>v_2(c). This is an actual prime-square owner's shape restriction, not a universal owner exclusion or squarefree-infinitude proof. For c=3 the earlier complete no-zero claim on odd n is stronger and remains valid.