# Sharper unconditional actual singleton prime-owner counts in logarithmic third and quarter corridors

*AI-assisted proof note, 28 December 2026. Independently checked.* This is a genuine ordinary-contact count (hence all square-depth contacts), requiring no structure of cofactor or paired companion. It strengthens the earlier O(sqrt X polylog X) trace enumeration in parts of the logarithmic corridors. The earlier third-quarter-sixth-owner-corridors proof gave a Pell refinement for sixths (m odd), and ordinary pointwise exclusion at shorter third/quarter widths; the new step is positive definite norm completion for the nonzero third/quarter carries. No general fixed-shift conclusion.

Fix nonzero rational shift c=r/s in lowest terms (r integer, s>0). For primes X≤p≤2X with p≡1 mod d, d=3 or4, let m=(p−1)/d and n=m+t (physical). Omit finitely many primes dividing rs. Count true contacts n!≡−r/s modp. Set
 (A,B)=(∏_{h=1}^t(dh−1),d^t) for t≥0,
 (A,B)=((-d)^u,∏_{h=0}^{u−1}(dh+1)) for t=−u<0.
Then A,B are coprime, p-units and n!/m!≡A/B modp.

Let κ>0 fixed and |t|≤κ log X/loglog X. For each direction, the numbers of actual contacts with NONZERO trace carry are bounded by
 - lower third, t≥0: X^{max(0,3κ−1)+o(1)};
 - lower third, t<0: X^{max(0,3κ−1/2)+o(1)};
 - lower quarter, t≥0: X^{max(0,2κ−1)+o(1)};
 - lower quarter, t<0: X^{max(0,2κ−1/2)+o(1)}.
Here o(1) depends on κ,c, uniform over all eligible offsets. A negative exponent before taking max actually implies no nonzero carry for sufficiently large X, not merely X^{o(1)}. Zero carries are exactly the prior fixed-offset trace exceptions (finite offsets and bounded traces), each yielding O_c(sqrt X) candidate primes; they are treated separately. The total count may take min with previous O_{c,κ}(sqrt X polylog X) general trace bound. Third improves nonzero-carry exponent below 1/2 for κ<1/2 on the positive flank and κ<1/3 on negative flank; quarter improves for κ<3/4 positive and κ<1/2 negative. In particular positive lower-quarter *integer-shift* corridor up to every fixed κ<3/4 has a true power improvement beyond the old pointwise zero threshold κ<1/2, without any zero cases.

Proof in thirds. Jacobi trace L≡1 mod3, 4p=L²+27M², |L|≤2sqrt p, and L(m!)³≡1 modp; derivation and primary attribution in [the earlier split Jacobi identities](factorial-actual-rational-split-jacobi.md). Define signed integers D=s³A³, E=−r³B³. The actual tame contact gives p | D−EL. Its signed carry q=(D−EL)/p is an integer. If q≠0, substitution of p and completion of a positive definite quadratic norm gives
   q L² + 27q M² + 4 EL = 4D,
   (qL+2E)² + 27(q M)² = 4qD+4E².                    (1)
For fixed t,q, RHS is a positive nonzero integer: if zero then qM=0, M=0, and p=L²/4 is an integral square, impossible. Its absolute size is X^{O_{c,κ}(1)} by bounds below. Number of integer pairs (x,y) with x²+27y²=N is at most 6τ(N) (view x+3y sqrt(−3) as an Eisenstein integer of norm N; at most τ(N) integral ideals of norm N, and at most six generators per principal ideal). This upper bound is X^{o(1)} uniformly for N≤X^C fixed C>0. Recover L=(x−2E)/q,M=y/q, then p uniquely, giving at most X^{o(1)} candidate p per t,q.

For t≥0, log|A|≤t log(3t+3)≤(κ+o(1))logX and B=X^{o(1)}. Hence |D|≤X^{3κ+o(1)}, |E|=X^{o(1)}, q=O(X^{3κ−1+o(1)}+X^{−1/2+o(1)}). For t=−u the roles of A and B reverse, so q=O(X^{−1+o(1)}+X^{3κ−1/2+o(1)}). This proves exponent bounds by counting nonzero integers q and X^{o(1)} offsets; signs included. If q=0 then D=EL, and L is a 3-adic unit. Equality of valuations forces t=v_3(s)−v_3(r) (with signed t as defined), hence at most one fixed offset and fixed trace L. For integer c, exact earlier classification: t=0,c=−1,L=1, or t=−1,c=3,L=1. Quick check: q=0 with integer positive t≥1 impossible by v3; negative t implies B divides 1 from coprimality and s=1, hence u=1,B=1,A=−3, L=27/c³ positive/negative according c, L≡1 mod3 forces c=3. At t=0, L=−1/c³ integral, L≡1 mod3 forces c=−1. Each O_c(sqrt X) by norm relation. For positive integer c, positive t≥0 entirely free of zero carries.

Proof in quarters. Gauss norm p=a²+b² and split trace relation 4a²(m!)^4≡−1 modp, so a²≡−b² gives (m!)² 2b ≡ζ sign ±1 modp. Put D=s² A²>0,E=r² B²>0, choose sign ε∈{±1} with p|D−2ε bE. Signed carry q=(D−2ε bE)/p. If q≠0,
   q a²+q b²+2ε E b=D,
   (q b+ε E)²+(q a)²=qD+E².                           (2)
RHS positive because q a≠0; a=0 would make p a square. Integer size polynomial in X. Number of solutions to x²+y²=N ≤4τ(N) by Gaussian ideal norms and four units. Recover b,a,p uniquely from q,t,ε and x,y. So X^{o(1)} candidates per q,t,ε. For t≥0, D≤X^{2κ+o(1)}, E=X^{o(1)} and q=O(X^{2κ−1+o(1)}+X^{−1/2+o(1)}); for t<0 q=O(X^{−1+o(1)}+X^{2κ−1/2+o(1)}). Sum all q nonzero, offsets, signs, giving stated exponents.
If q=0, D=2ε bE implies B² divides s² A², hence B divides s (A,B coprime). Since B grows strictly eventually along either side, only finitely many fixed offsets survive, each determining trace b up to sign. For integer c (s=1), B=1 forces t=0 or −1. At t=0 D=1 odd, impossible. At t=−1 D=16 so b=±8/c² integer, c=±1 or±2. These are precisely earlier zero exceptions, O_c(sqrt X) candidates. No zero carry for any integer c at positive t≥0.

Reflection: complement n'=p−1−n=(d−1)m−t gives Wilson n!n'!≡(−1)^{n+1}; for fixed integer or rational c, reflected contact is to one of two fixed rational reciprocal shifts ±1/c, and the sign depends only on parity. Thus same counts apply to upper thirds/quarters with t-direction reversed and with zero carries treated at fixed reflected offsets. Alternatively direct norm completion at upper anchors yields the same exponents. No hidden pairing assumption: starts with just one genuine ordinary contact.

No dependence on phase, Wilson distribution, or deep analytic estimates. Divisor bound and elementary quadratic ideal-count estimates suffice. Asymptotic comparison with prior trace count: for each fixed κ in the improving ranges above, the true nonzero-carry candidate count is polynomially smaller than sqrt X. Even where zero carries remain, one can explicitly list their fixed offset/trace slice separately; not claiming improvement of full count including that slice. All exponents rigorous for fixed κ, c.

Exact computational sanity check follows separately. Attribution: prior Gauss/Jacobi congruences as in factorial-actual-rational-split-jacobi.md; previous sixth Pell carry proof shares the idea of norm completion but uses an indefinite norm, not the positive definite third/quarter formulas above. No priority claim beyond repository extension. No publication by subagent pending root/audit.


## Independent arithmetic check

Verified every actual rational tame contact for primes 7≤p<5000, d=3,4 splitting, physical |t|≤12 and shifts r/s with −20≤r≤20 nonzero, 1≤s≤4, gcd(r,s)=1. Integer residue, trace norm and signed carry, then exact norm completion (1)/(2):
```javascript
function prime(p){for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function sq(n){let r=Math.round(Math.sqrt(n));return r*r===n?r:-1}
function mod(a,M){return (a%M+M)%M}
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a}
let rows=0,nonzero=0,zeros=0,by={};
for(let p=7;p<5000;p++)if(prime(p))for(let d of [3,4])if((p-1)%d===0){
 let P=BigInt(p),m=(p-1)/d,L=0,M=0,a=0,b=0;
 if(d===3){for(let z=1;27*z*z<4*p;z++){let l=sq(4*p-27*z*z);if(l>=0){let sn=l%3===1?l:-l;if((sn%3+3)%3===1){L=sn;M=z;break}}}if(!L)throw Error("norm III "+p)}
 else{for(let y=2;y*y<p;y+=2){let x=sq(p-y*y);if(x>0){a=x;b=y;break}}if(!a)throw Error("norm IV")}
 let fact=Array(p).fill(1n);for(let i=1;i<p;i++)fact[i]=fact[i-1]*BigInt(i)%P;
 for(let t=-Math.min(12,m-1);t<=Math.min(12,p-1-m);t++){
 let A=1n,B=1n;if(t>=0){for(let h=1;h<=t;h++)A*=BigInt(d*h-1);B=BigInt(d)**BigInt(t)}
 else{A=(-BigInt(d))**BigInt(-t);for(let h=0;h<-t;h++)B*=BigInt(d*h+1)}
 for(let s=1;s<=4;s++)for(let r=-20;r<=20;r++)if(r&&gcd(r,s)===1&&mod(fact[m+t]*BigInt(s)+BigInt(r),P)===0n){
 rows++;let q,D,E,sg=1n;
 if(d===3){D=(BigInt(s)*A)**3n;E=-((BigInt(r)*B)**3n);let z=D-E*BigInt(L);if(z%P)throw Error("bad cubic");q=z/P;
 if((q*BigInt(L)+2n*E)**2n+27n*(q*BigInt(M))**2n!==4n*q*D+4n*E**2n)throw Error("completion");}
 else{D=(BigInt(s)*A)**2n;E=(BigInt(r)*B)**2n;let z=D-2n*BigInt(b)*E;if(z%P){sg=-1n;z=D+2n*BigInt(b)*E}if(z%P)throw Error("bad quartic");q=z/P;
 if((q*BigInt(b)+sg*E)**2n+(q*BigInt(a))**2n!==q*D+E**2n)throw Error("completion");}
 let tag=`d${d} ${t>=0?"+":"-"} ${q===0n?"zero":"nonzero"}`;by[tag]=(by[tag]??0)+1;
 if(q){nonzero++}else{zeros++;}
 }
 }
}console.log({rows,nonzero,zeros,by})
```
PASS 2883 actual tame contacts, 2842 nonzero and 41 zero carries. Breakdown: d3 negative 671 nonzero+7 zero; d3 nonnegative 810+8; d4 negative 541+17; d4 nonnegative 820+9. No enumeration extrapolation.

