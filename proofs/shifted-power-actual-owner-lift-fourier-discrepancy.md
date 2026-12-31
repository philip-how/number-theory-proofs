# Square-root cancellation discrepancy for actual lifted radix owners

An elementary p-adic complete Fourier calculation gives square-root cancellation in the lifted reciprocal phases. Fix integers a≥2,c≠0,e≥2, odd prime p∤ac and actual depth p^e|a^n+c. Let d=ord_p(a), w=v_p(a^d−1)<e, and r=e−w≥1. For every interval of N consecutive orbit exponents, the discrepancy of a^j/p^e mod1 is
 D_N ≪_e p^(−r)+p^min(r,e/2)(log p)^2/N.                 (1)
For the actual integer cofactor U=(a^n+c)/p^e and every interval of N consecutive radix-prefix indices j∈[j0,n], where j0≥0, its phases frac(U/a^j) obey the same discrepancy with an extra O_c(1/(p^e a^j0)). The b-word radix distribution differs in total variation from uniform by O(a^b) times this discrepancy.

For an ordinary p at arbitrary depth e, a trivial complete Fourier estimate gives exponent e−1; (1) reduces it to e/2 for e≥3. For example at actual ordinary cubic depth, uniform individual prefixes already follow whenever p^(3/2)log²p=o(N), rather than p²log²p=o(N). No large tame-order hypothesis or average over primes is needed. If w≥e no nontrivial principal lift exists and this theorem does not apply. This is a digital constraint, not an unrestricted owner exclusion.

## 1. Complete twisted sums in the principal parameter

Write A=a^d=1 mod p^w and u=log(A)/p^w∈Z_p^*, using the convergent p-adic logarithm. For h with 1≤h<p^r, put v=v_p(h), h0=h/p^v, and r'=r−v≥1. On the tame class j=b+dt with 0≤b<d, the orbit exponential at frequency h, up to a constant phase of modulus one, is
 e_(p^r')(h0 a^b g(t)),  g(t)=(A^t−1)/p^w.
Here A^t=exp(p^w u t), for t∈Z_p; this matches all integer exponents including negative ones. The sequence is periodic modulo p^r', as follows by LTE or the expansion. Its complete discrete Fourier coefficients are
 S_b(k)=Σ_(t mod p^r') e_(p^r')(h0 a^b g(t)−k t),   k mod p^r'.
We claim
 |S_b(k)|≤p^min(r',(r'+w)/2)
and S_b(k)=0 unless k≡h0 a^b u mod p. The claim is stated for p≥5; the single prime p=3 at fixed e can use the trivial complete Fourier bound and be absorbed into final constants depending on e.

If r'≤w, g(t)≡ut mod p^r' (the exponential terms of degree≥2 have valuation ≥w), so the claim follows directly from linear character orthogonality.

Now r'>w. For every t0∈Z_p,
 g'(t0)=u A^t0,    g''(t0)=p^w u² A^t0,
and the jth Taylor coefficient for j≥1 is p^((j−1)w)u^j A^t0/j!. Put s=r'−w and m=floor(s/2).

If s is even, split t=t0+p^m z with t0 mod p^m and z mod p^(r'−m). Taylor expansion modulo p^r' has only the constant and linear terms in z; the quadratic coefficient has valuation 2m+w=r', and all higher terms vanish. Indeed for j≥3 their valuation is jm+(j−1)w−v_p(j!)≥2m+w, since p≥5 and v_p(j!)≤(j−1)/(p−1). Orthogonality of the z sum forces
 h0 a^b u A^t0 ≡ k mod p^(r'−m)=p^(w+m).
The map t0 mod p^m ↦ A^t0 mod p^(w+m) is injective by LTE, since ord of A modulo that modulus is p^m. Thus at most one t0 survives and its sum has modulus p^(r'−m)=p^((r'+w)/2). The forced congruence also gives the asserted support modulo p.

If s is odd, use the same split, now 2m+w=r'−1. The quadratic term survives at exactly valuation r'−1, with coefficient p^w u² A^t0/2 before multiplication by p^(2m). Higher Taylor terms have valuation ≥r': for j=3 this is because p≥5 and (j−2)(m+w)−1≥0, and for j≥4 use (j−2)(m+w)−1−(j−1)/(p−1)>0 or ≥0. Write z=z0+p z1, z0 mod p and z1 mod p^(r'−m−1). The quadratic phase depends only on z0. The z1 sum forces
 h0 a^b u A^t0≡k mod p^(r'−m−1)=p^(w+m),
again allowing at most one t0. Its inner sum has factor p^(r'−m−1), times a complete quadratic Gauss sum over z0 mod p of modulus sqrt p (the quadratic coefficient after division by p^(r'−1) is the unit h0 a^b u² A^t0/2). Therefore |S_b(k)|≤p^(r'−m−1/2)=p^((r'+w)/2). This includes s=1,m=0 without alteration. The support modulo p is again forced. This proves the claim.

## 2. Completion and summation over tame classes

For each b, the selected exponent interval in j gives one consecutive interval I_b in t, possibly empty. Since S_b(0)=0, complete periods of length p^r' sum to zero; reduce each interval to a consecutive residual interval modulo p^r' of length less than p^r'. Fourier inversion bounds its sum by
 (1/p^r') Σ_(k mod p^r') |S_b(k)| |Σ_(t∈I_b) e_(p^r')(−kt)|.
For nonzero k the last geometric Dirichlet sum has magnitude O(p^r'/||k||_(p^r')), where ||·|| is nearest-multiple integer distance. All supported k are nonzero. Furthermore the support conditions k≡h0 a^b u mod p are disjoint across 0≤b<d: these d residues are distinct nonzero because d is the tame order. Therefore summing completion bounds across b, even though the intervals I_b may have different lengths, gives
 |Σ_(j in original interval) e_(p^e)(h a^j)| ≪ p^min(r',(r'+w)/2) Σ_(1≤k<p^r') 1/||k||_(p^r')
 ≪_e p^min(r',(r'+w)/2) log p
 ≤ C_e p^min(r,e/2) log p.
The final inequality follows from r'≤r and r'+w≤e. For p=3 the discrepancy bound (1) is automatic after enlarging C_e, because p^(−r)≥3^(−e) and discrepancy is at most one.

The classical Erdős–Turán inequality with frequency cutoff p^r−1 now gives (1), the harmonic sum contributing another O_e(log p). The actual prefix transfer follows because frac(U/a^j) equals (a^(n−j) mod p^e)/p^e plus c/(p^e a^j) modulo one; expand or contract test intervals by the uniform bound on the latter. Radix words correspond to the a^b cylinder intervals, so total variation follows by summation over those intervals.

The argument uses only elementary local Taylor expansions, complete quadratic Gauss sums and Fourier completion, and applies to every actual owner in the stated lift regime. It does not control the number of such owners or imply a fixed-shift squarefree theorem.