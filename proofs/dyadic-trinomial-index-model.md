# Trinomial fields that record square factors of prime-index dyadic values

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Let $r>3$ be an odd prime, $\sigma=\pm1$, and put
$$
N_\sigma=2^r+\sigma,\qquad f_{r,\sigma}(x)=x^r+2\sigma r x+r-1.
$$
If $\theta$ is a root and $K_{r,\sigma}=\mathbb Q(\theta)$, then for every prime $p>r$,
$$
v_p(\operatorname{disc}K_{r,\sigma})=v_p(N_\sigma)\bmod2,\qquad
v_p([\mathcal O_{K_{r,\sigma}}:\mathbb Z[\theta]])=\left\lfloor v_p(N_\sigma)/2\right\rfloor .
$$
Thus an actual primitive square witness is exactly a large prime index defect in this explicit order. Every splitting field has Galois group $S_r$. The splitting fields for all prime indices and both signs are mutually linearly disjoint. This gives an exact algebraic model, not a bound on the occurrence or size of the defects.

## Discriminant and local index

The polynomial $f_{r,\sigma}(x+1)$ is Eisenstein at $r$: its constant is $r(1+2\sigma)$ and all the other nonleading coefficients are divisible by $r$. The trinomial discriminant formula gives
$$
\operatorname{disc} f_{r,\sigma}
=(-1)^{r(r-1)/2}r^r(r-1)^{r-1}(1+\sigma 2^r).
$$
Hence a prime $p>r$ dividing the discriminant divides $N_\sigma$. Write $e=v_p(N_\sigma)>0$. Modulo $p$ any multiple root satisfies $x^{r-1}=-2\sigma$, whence $f_{r,\sigma}(x)=(r-1)(1+2\sigma x)$ at that root. The only multiple root is therefore $a=-\sigma/2$, of multiplicity exactly two. At the same rational point in characteristic zero,
$$
f(a)=-N_\sigma/2^r,\qquad
f'(a)=\sigma r2^{1-r}N_\sigma,\qquad
f''(a)/2=-\sigma r(r-1)2^{1-r}.
$$
Hensel factorization of $f(a+y)$ gives a monic quadratic $y^2+u y+v$ times an integral factor $J(y)$ with $J(0)$ a unit, whose reduction has no repeated root. From the values of $f(a)$ and $f'(a)$, $v_p(v)=e$ and $v_p(u)\ge e$. The quadratic discriminant has valuation $e$. Over the odd local residue characteristic, the quadratic algebra is unramified (possibly split) for even $e$, or tamely ramified with discriminant exponent one for odd $e$. The other local factors are unramified. Deduce the claimed $p$-index from the discriminant-index formula. When $e$ is even the quadratic splits precisely if $-\sigma (N_\sigma/p^e)/(2r(r-1))$ is a square modulo $p$, by reducing $J(0)\equiv f''(a)/2$ and the quadratic discriminant after dividing by $p^e$.

For completeness, the order is maximal at $r$, since an Eisenstein root after translation is a uniformizer in the totally ramified degree-$r$ local field. At 2 put $a_2=v_2(r-1)$. If $a_2=1$, $f$ is Eisenstein and the index is odd. If $a_2\ge2$, the Newton polygon has vertices $(0,a_2),(1,1),(r,0)$; it gives a rational root $\alpha$ of valuation $a_2-1$ and a monic degree-$(r-1)$ factor whose roots have valuation $1/(r-1)$. This latter factor is irreducible and its root is a uniformizer, so it gives a maximal local order on its own. The resultant between the two factors has 2-adic valuation one: at every root $\pi$ of the large factor, $v_2(\alpha-\pi)=1/(r-1)$. The index of the full order at 2 is therefore of valuation exactly one.

## Transpositions and independent splitting fields

The nontrivial odd factors in the minus case all have order $r$ for the base 2. In the plus case, outside $3$, they have order $2r$, and $v_3(N_+)=1$. In both cases these primitive primes exceed $r$. For minus, $N_-\equiv7\bmod8$ is nonsquare; for plus, $N_+/3\equiv3\bmod8$ is nonsquare. Consequently some primitive $p>r$ occurs to odd valuation. At that prime the inertia group in the splitting field contains a transposition: only the quadratic factor above is ramified, and its tame inertia swaps its two roots while fixing the unramified ones. An irreducible prime-degree polynomial gives a primitive transitive group; the graph of conjugates of a transposition is connected by primitivity, so its edge transpositions generate $S_r$.

The quadratic sign fields are independent. Indeed the polynomial discriminant has square class $(-1)^{(r-1)/2}r(1+\sigma 2^r)$. In any nonempty product of these classes take a largest index $r$ and one sign appearing at that index. An odd-valuation primitive prime $p>r$ of that sign occurs in no other term of the product. It cannot divide a prime prefactor with smaller or equal index; and its multiplicative order rules out all smaller indices and the opposite sign at $r$. Thus the product is not a square.

Two splitting fields have trivial intersection because each group is an $S_r$ with $r\ge5$, and every nontrivial common quotient would contain the common quadratic sign field. For any finite collection let $G$ be the Galois group of its compositum, embedded in the product of the symmetric groups. Its commutator has surjective projections to the alternating groups and to every pair of alternating groups, by pairwise disjointness. A subdirect product of nonabelian simple groups with full pair projections is the full product: induct using Goursat's lemma, since a nontrivial shared simple quotient at the next step would come from one factor and give a forbidden pair diagonal. Thus $G$ contains the full product of alternating groups. Independence of the sign fields gives surjectivity on the remaining sign quotient, proving $G=\prod S_r$ over the selected signed indices.

In particular for even $e$ the actual index defect is invisible to the field discriminant at $p$. Independence of these fields does not, by itself, control the fixed-integer lift modulo $p^2$.
