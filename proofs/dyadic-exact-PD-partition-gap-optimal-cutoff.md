# Exact Poisson–Dirichlet partition-gap classification and optimal density cutoff

**Scope:** AI-assisted mathematical deduction, separately checked, with exact integer certificates. Uses the named PD predecessor law and Ogarko inequality, not independently re-proved. Concerns eventual-ALL-squarefree shifts rather than the fixed-shift infinitude cases of Erdős #1102.

This concerns the earlier global upper count of shifts c whose dyadic shifted powers are eventually ALL squarefree, not the property P fixed-shift squarefree-infinitude question. The named inputs are the prime-predecessor PD(1) law and Ogarko v2 local determinant profile as specified in the earlier proof, [partition-gap sieve](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/dyadic-eventual-good-shift-predecessor-partition-gap-sieve.md). Here the combinatorial gap event is completely characterized in the relevant parameter range, letting us bound the precise ceiling of the union-bound/local-profile approach.

## 1. Exact classification

Fix 7/12<α<3/5, set a=1−α and δ=2α−1. Let a summable multiset of positive components total 1. Call components >δ large, and let L their total, s=1−L. There are at most five large components because δ>1/6. There exists a subset sum in [a,α] if and only if the large components can be partitioned into two parts each of sum ≤α.

Indeed a subset sum in [a,α] partitions all components (each side ≤α), and hence the same partition restricted to large components works. Conversely if a subset of the large components has sum t≤α and its complementary large sum L−t≤α, then t+s≥1−α=a. If t≥a no small components needed. If t<a, add the small components in any enumeration until a is reached/crossed: each is ≤δ=α−a, so the first crossing is ≤α. If the partial sums never cross, their limit is a and taking the entire small set gives a. This also handles countably infinite parts. Thus a partition gap depends only on the finite list of large components and its two-bin packing feasibility.

It follows that a gap occurs EXACTLY when one of the following four disjoint events occurs:
1. a part >α;
2. three distinct indexed parts whose every pair exceeds α;
3. four ordered parts x≤y≤z≤v with x+v>α and x+y+z>α;
4. five ordered parts x≤y≤z≤w≤v with x+y+z>α.

For ≤2 large components the only obstruction is an oversized part. For three large components not oversized, the obstruction is precisely that every pair exceeds α (else that pair and remaining singleton make a feasible partition). For four large components not oversized, failure requires x+y+z>α from the largest singleton/complement partition. In the pair split {x,v}/{y,z}, one of the pair sums must exceed α. If y+z>α then y,z,v are a triple witness; otherwise x+v>α and we have the four-part star witness. These witnesses all suffice for failure in any larger multiset by restricting any alleged partition to them.

With five large parts no singleton or pair can exceed α: any pair has sum <1−3δ=4−6α<α (since α>4/7), and singles are smaller. The two/three split obstruction therefore holds exactly if every triple exceeds α, equivalently the smallest triple does. Then all singleton/four splits also fail. Conversely any five-part witness of type 4 has all five components >δ: if x≤δ then w+v≥y+z and total≥x+2(y+z)>2α−x≥1, impossible. Thus the five-part witness is unique, and mutually disjoint from the other three. The earlier elementary arguments prove uniqueness/disjointness of oversized, triple and star witnesses: for triple smallest part >δ by summing its two pair inequalities; two triples give disjoint heavy pairs; a star has v<1−α and each leaf >α−v>δ, cannot coexist with a disjoint heavy pair or triple, and total leftover <α−v prevents a second leaf bank. An oversized part cannot coexist with another witness since that witness would have a heavy subset disjoint from it. All arguments concern indexed components with multiplicity.

## 2. Exact PD probability and a narrow rigorous optimal bracket

PD(1) has ordered factorial moment measure ∏ dx_i/x_i on the positive simplex, as derived from size-biased GEM in the earlier proof. Since each witness is unique up to order (center fixed for the star, leaves ordered), all four disjoint event probabilities are integrals over their exact sorted domains. Hence the total gap density is precisely

    D(α)=−log α+I(α)+J(α)+K(α)

where I is the earlier sorted triple integral over x+y>α, x+y+z<1; J the earlier sorted star integral over x+v>α, x+y+z>α, x+y+z+v<1; and K is the integral over

    0<x<y<z<w<v,   x+y+z>α,  x+y+z+w+v<1

of dx dy dz dw dv/(xyzwv). Boundary ties and inequalities have PD probability zero. The witness components exceed δ and therefore lie in a finite number of ranked components, so prime-predecessor finite-dimensional PD convergence applies. D is continuous and strictly decreasing in this interval. Indeed widening the excluded middle interval can only decrease the gap event; positive PD probability of a part in (α1,α2] witnesses strict loss between α1<α2, as that part itself gives a middle-interval subset at α2.

The local-profile threshold R/I_profile in Ogarko v2 is within (0.5254230,0.5254231), as follows by bounding log 2 with 20 positive atanh terms and its geometric tail. The exact PD threshold α_* defined by D(α_*)=R/I_profile is in

    0.59385 < α_* < 0.59390.                            (1)

Here is a rational interval certificate. Set N=20000, scale M0=10^18. For α=A/N, lower-bound each integral by full grid cells whose integer lower corners are strictly ordered and satisfy the strict lower inequalities at their lower corners, upper sum bound Σi+k≤N for k-dimensional cube, as before. Each cell contributes at least ∏1/(i+1). Use prefix sums of floor(M0/(u+1)) over u=1,…,N then integer-floor division by products of other i+1. For upper bound include all weakly ordered cubes meeting the region: if a lower inequality involves m coordinates, allow their lower integer sum+m>A, and Σi<N; all indices ≥2A−N because every witness part >δ. Each full cell contributes at most ∏1/i; use prefix sums of ceil(M0/u), then integer ceiling division. Upper boxes with repeated indices may include more of the cube than sorted domain, but this overcounts only, as desired. Lower and upper loop bounds below only omit cells that cannot satisfy the domain requirements; for lower bounds extra exclusions are harmless.

Numerical certificate (each I/J/K integer is scaled by M0):
- A=11877 LOWER: I=4336504872232525, J=297855547585, K=271033491. Counts of included grid boxes 1151928592, 150494950, 279277125. Lower bound including −log α exceeds 525465319760701337/M0 > 0.5254231.
- A=11878 UPPER: I=4368314799216302, J=337623610615, K=376786381. Counts 1159871075, 170464185, 378268434. Upper bound including −log α is <525412976759935833/M0 < 0.5254230.
For the rational log bound take z=(N−A)/(N+A), L=2Σ_{j=0}^{19} z^(2j+1)/(2j+1), U=L+2z^41/[41(1−z²)]. Then L<−log α<U. These comparisons prove (1).

Exact reproducible loop structure (C++17, 64-bit unsigned integers; all prefix and product values below 2^64 at N=20000). The earlier calculation's broad lower loop bound is retained rather than maximizing admitted cells:

```cpp
#include <bits/stdc++.h>
using namespace std;
using U=unsigned long long;
U up(U x,U y){return x/y+(x%y!=0);}
int main(){
 const int N=20000;const U M=1000000000000000000ULL;
 for(bool upper:{false,true}){
 int A=upper?11878:11877;
 vector<U>P(N+1);
 for(int i=1;i<=N;i++)P[i]=P[i-1]+(upper?up(M,i):M/(i+1));
 U I=0,J=0,K=0;
 auto add=[&](U &v,int lo,int hi,U den){
  if(hi>=lo){U x=P[hi]-P[lo-1];v+=upper?up(x,den):x/den;}
 };
 if(!upper){
 for(int i=max(1,2*A-N+1);i<(N+2)/3;i++)
 for(int j=max(i+1,A-i+1);j<(N-i+1)/2;j++)
 add(I,j+1,N-i-j-3,U(i+1)*(j+1));
 for(int i=max(1,2*A-N+1);i<(N+3)/4;i++)
 for(int j=i+1;j<(N-i+2)/3;j++)
 for(int k=max(j+1,A-i-j+1);k<=(N-i-j-5)/2;k++)
 add(J,max(k+1,A-i+1),N-i-j-k-4,U(i+1)*(j+1)*(k+1));
 for(int i=max(1,2*A-N+1);i<N/5;i++)
 for(int j=i+1;j<=(N-i)/4;j++)
 for(int k=max(j+1,A-i-j+1);k<=(N-i-j)/3;k++)
 for(int l=k+1;l<=(N-i-j-k-6)/2;l++)
 add(K,l+1,N-i-j-k-l-5,U(i+1)*(j+1)*(k+1)*(l+1));
 }else{
 int s=max(1,2*A-N);
 for(int i=s;i<=N/3;i++)
 for(int j=max(i,A-i-1);j<=(N-i)/2;j++)
 add(I,j,N-i-j-1,U(i)*j);
 for(int i=s;i<=N/4;i++)
 for(int j=i;j<=(N-i)/3;j++)
 for(int k=max(j,A-i-j-2);k<=(N-i-j)/2;k++)
 add(J,max(k,A-i-1),N-i-j-k-1,U(i)*j*k);
 for(int i=s;i<=N/5;i++)
 for(int j=i;j<=(N-i)/4;j++)
 for(int k=max(j,A-i-j-2);k<=(N-i-j)/3;k++)
 for(int l=k;l<=(N-i-j-k)/2;l++)
 add(K,l,N-i-j-k-l-1,U(i)*j*k*l);
 }
 cout<<A<<" "<<I<<" "<<J<<" "<<K<<"\n";
 }
}
```

## 3. Consequence and exact limitation

The all-scale proof of the earlier ordinary-prime partition gap now works with α=0.59385: D(α)>R/I_profile and the discarded small-order primes have density zero by the elementary product bound. Thus at every sufficiently large Q there are ≫Q/log Q ordinary primes p comparable to Q with ord_p2≫Q^0.59385. Applying precisely the same additive large sieve gives the opposite-direction estimate

    # { 1≤c≤X: 2^n+c eventually always squarefree } ≪ X^0.703075 log(2X),

and finite-block exponent 1−0.296925 a for block length X^a, 0<a≤1. The uniform arithmetic progression, polynomial shift and subpower family extensions retain their earlier hypotheses with the improved parameter if desired. The numerical tightening is small; the qualitative point is the exhaustive finite partition classification and optimality within THIS use of the density union bound: for any α≥0.59390, the exact density of the partition-gap event is below the normalized local Wieferich upper bound. The two separate inequalities alone no longer imply a positive intersection with ordinary primes. Any substantial improvement needs other information, not merely enumerating more partition witnesses in PD(1). This does not limit other order-distribution methods or assert sharpness of the actual eventual-good shift count, and does not settle squarefree infinitude for a fixed shift.

**Improved profile and sharp information barrier.** Ogarko v2 §8.4 also supplies (8.2) for d0=808/9951, with the same weight F and Rhat=2.35823683802; after division by I_profile this is 0.5254173510634838… . The same lower and upper certificates bracket this stricter normalized bound too, so α=0.59385 remains valid and α≥0.59390 is beyond the exact gap-density threshold even with that named bound. More concretely, as a surrogate Wieferich set take precisely D_α, the actual prime-predecessor gap set, for any α such that its natural density is ≤Rhat/I_profile. By PNT partial summation its scaled F-weight is asymptotic to D(α) I_profile times the scale, so it satisfies the local-profile upper inequality, yet contains every gap prime. This explicitly demonstrates that the stated local-profile and predecessor-gap information alone cannot force an ordinary gap prime beyond the threshold. It does not claim compatibility with every other Wieferich restriction, nor give a model of actual base-2 Fermat quotients.
