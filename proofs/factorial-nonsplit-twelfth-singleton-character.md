# Exact singleton quadratic-character screens at nonsplit twelfths

*AI-assisted unconditional proof note.* Genuine pointwise ordinary (hence square) owner exclusion at the stated positions. This concerns primes p≡5 mod24, not the published complementary twelfths for p≡11 mod24 or split twelfths p≡1 mod12. No generic fixed-shift conclusion.

Let p=24k+5 be prime, χ=(·/p), and set
 a=(p−5)/12=2k,   b=(5p−1)/12=10k+2.
Then
                  χ(a!)=(-1)^k,     χ(b!)=−(-1)^k.             (1)
In particular for any fixed nonzero integer c and sufficiently large p, exactly one of these two rows is excluded by the necessary quadratic character test for p|n!+c. Their two reflections p−1−a, p−1−b have the same respective quadratic characters by Wilson, since χ(−1)=1. Thus for p≥29, at least two of these four distinct actual factorial rows are guaranteed free of this particular ordinary p owner, and hence of its square, for every such p without assuming companion contact.

## Direct finite character identities (no analytic class-number input)

For nonprincipal even character η modulo p put Sη(x)=∑_{1≤j<px}η(j) at nonintegral endpoints px, with Sη(0)=0. Reflection gives Sη(1−x)=−Sη(x). For integer m≥2 coprime to p,
    ∑_{i=0}^{m−1}Sη((x+i)/m)=barη(m) Sη(x)                 (2)
at endpoints in question. Indeed subtract the sum ∑Sη(i/m), which is zero by reflection. The difference counts j with ip/m<j<(i+x)p/m. The map j↦m j−ip is a bijection from these intervals onto integers 1≤r<px: for each r there is exactly one i∈[0,m−1] making r+ip divisible by m, since p is invertible mod m. The character transforms by η(j)=barη(m)η(r). All fractions below have denominators coprime to p, so no endpoint equality occurs except i=0, excluded by j>0.

For p≡5 mod24, χ even and χ(2)=χ(3)=−1 by quadratic reciprocity. Doubling at x=1/3 gives Sχ(1/6)+Sχ(2/3)=−Sχ(1/3), hence Sχ(1/6)=0. Doubling at x=1/6 now gives
                  Sχ(1/12)−Sχ(5/12)=0.
Tripling at x=1/4 gives Sχ(1/12)+Sχ(5/12)+Sχ(3/4)=−Sχ(1/4), hence
                  Sχ(1/12)+Sχ(5/12)=0.
Therefore both sums vanish. Exactly half of the first a and first b integers are quadratic nonresidues, since a=2k,b=10k+2, giving signs (1). Wilson reflection χ(n! (p−1−n)!)=χ((-1)^{n+1})=1 proves the reflected assertion.

## Exact fixed offset consequences

For integer offset t define signed nonzero rational
 g_t(d)=∏_{j=1}^t (12j−d)/12 when t≥0, and g_t(d)= [∏_{j=t+1}^0(12j−d)/12]^(−1) when t<0.
Here d=5 at a and d=1 at b; empty product one. For fixed t and sufficiently large p the physical factorial transfer equals g_t(d) modp. Thus the necessary tests are
 p|(a+t)!+c ⇒ χ(c/g_t(5))=(-1)^k,
 p|(b+t)!+c ⇒ χ(c/g_t(1))=−(-1)^k.
Reflected rows have the same condition with c g_t(d) in place of c/g_t(d), which is equivalent because χ is quadratic. Every fixed rational test passes on exactly half of the primes p≡5 mod24 and fails on the other half: its primitive quadratic conductor has 2-adic part at most 8, so the two compatible lifts to the modulus with 48 replacing 24 agree on χ(r) while switching k parity; prime number theorem in fixed reduced progressions gives equal counts. This includes rational squares and negative squares, whose character is constant on the progression. The finitely many primes dividing numerator or denominator are omitted. For c=1,t=0 the lower a misses every p≡29 mod48, the b misses every p≡5 mod48, and so do their respective reflections.

Exact finite checker:
```javascript
function prime(p){for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function pow(a,e,p){let r=1;while(e){if(e%2)r=r*a%p;a=a*a%p;e=Math.floor(e/2)}return r}
let checked=0;
for(let p=5;p<10000;p+=24)if(prime(p)){
  let k=(p-5)/24,a=2*k,b=10*k+2,f=1,fa=1,fb=1;
  for(let j=1;j<=b;j++){f=f*j%p;if(j===a)fa=f;if(j===b)fb=f}
  let t=k%2?p-1:1;
  if(pow(fa,(p-1)/2,p)!==t||pow(fb,(p-1)/2,p)!==(p-t))throw Error("mismatch "+p);
  checked++;
}
console.log("PASS",checked);
```
The checker passes all 157 primes p≡5 mod24 below 10,000. The case p=5 has a=0,b=2 and b is its own reflection; the signs remain correct. Four distinct rows are guaranteed for p≥29. The sufficiently large stipulation applies to nonzero offsets and fixed shifts.

## Independent finite offset banks across both nonsplit twelfth anchors

For arbitrary sufficiently large fixed T, choose lower offsets t=(q+5)/12 for primes q≡7 mod12 in (6T,12T−5], and upper offsets t=(q+1)/12 for primes q≡11 mod12 in (6T,12T−1], in both cases omitting q|c. Let the total number be M≫T/log T by fixed-progressions PNT. For each chosen position use the necessary quadratic test above (or its reflected version, same test). As p tends to infinity among primes p≡5 mod24, these M tests have exactly the joint limiting law of independent fair trials, even combining the two anchors. This means density 2^{−M} for any specified pass/fail pattern, an upper bound for actual simultaneous passes, not an assertion of actual hits.

Proof: order offsets separately on each side, and write r_i=c/g_t(d). The private prime q_i=12t−d occurs to odd valuation −1 at its own offset and every later offset on that side, never earlier. It cannot occur in the other side's numerator factors, which have the other residue modulo12 and are all <2q_i; powers of12 in denominators irrelevant. Take cyclotomic base B=Q(ζ_48); these primes q_i>6T are unramified and avoid c, so their ideal valuations of rational numbers equal ordinary valuations. The resulting parity matrix is block-triangular with diagonal ones, yielding rank M in B^×/B^{×2}. Therefore B(r_1^{1/2},...,r_M^{1/2})/B has degree 2^M, and is Galois over Q. For each fixed base Frobenius class p=5 or29 mod48, its 2^M lifts yield every sign vector (χ_p(r_i)) exactly once. The target signs (±)(−1)^k are fixed on each class. Conjugacy invariance holds since everything is abelian over Q (quadratic extensions composited with abelian B). Chebotarev proves the stated independence. The growing short-window mean half-screen also follows from [the factorial character distribution theorem](factorial-character-distribution-over-primes.md), already applicable to these nonsplit rational anchors; that mean theorem is not claimed new. The new information is the exact baseline and hence exact individual/fixed finite-menu arithmetic restrictions.
