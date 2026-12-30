# Named ABC accelerates the fixed-shift strict-singleton demand

AI-assisted partial deduction, 30 December 2026. This is a quantitative refinement of [Native-coordinate summability and strict singletons](shifted-power-native-coordinate-summability-strict-singletons.md), §§1–5.1, using the named independently verified rational ABC statement. It concerns individual fixed shifts and genuine early singleton contacts, not averaged translating menus. The coordinate hypothesis and any upper owner-count hypotheses remain unproved. No claim of squarefree recurrence is unconditional here.

The corresponding accelerated Fermat prime-rank bank scale log X·log_3 X/log_2 X (iterated natural logarithms) is **already** proved in [Conditional Fermat squarefree laws on growing almost-prime layers](fermat-growing-almost-prime-rank-density.md), with explicit constants. We do not repropound that theorem. The addition here is the accelerated linear strict-singleton demand, including the mixed native/ordinary result with no bank-count premise.

## 1. Named ABC gives a sublinear logarithmic height cap, quantitatively

Use the independently kernel-verified [original rational abc statement](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/logs/AbcInequalityRationals.lean), NaturalInequalityAt lines 14–17 and AbcInequality line 38, which asserts for coprime positive summands x+y=z,
$$
 z\le K_j\,\operatorname{rad}(xyz)^{1+1/(j+1)},\qquad
 K_j=2^{2^{2^{12j+90}}}\quad(j\in\mathbb Z_{\ge0}).
$$
The exact statement and proof passed the independent [Sutherland verifier report](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/index.html), target AbcInequalityRationalsProved, including the comparator and kernel checks and only three standard axioms. This is use of that named theorem, not a local replay or independent reconstruction. Its role in the quantitative Fermat bank conversion above is already established (there the readable edition's slightly different explicit constant was used).

For fixed integers a≥2, c≠0 with gcd(a,c)=1, set W=|a^n+c| and L=log W∼n log a for positive n→∞. For c>0 use coprime positive summands a^n+c=W; for c<0 and n large use W+|c|=a^n. Their radical is at most rad(a|c|)·rad(W), and the larger sum's logarithm is L+o(1). Choose
$$
 j=\left\lfloor\frac{\log_2\log_2\sqrt L-90}{12}\right\rfloor
$$
for sufficiently large L, where log_2 in this formula means base-two logarithm (below we use iterated natural logarithms with subscripts, explicitly distinguished). Then 2^{12j+90}≤log_2√L and hence log K_j=(log 2)·2^{2^{12j+90}}≤sqrt L. Also j=(log log L)/(12 log 2)+O(1). Taking logarithms of the inequality gives
$$
 \log W-\log\operatorname{rad}(W)
 \le (12\log2+o(1))\frac{L}{\log\log L}.
$$
Indeed the fixed radical factor contributes O(1), the log K_j term is O(sqrt L), and ε/(1+ε)=1/(j+2)=(12 log2+o(1))/loglog L. Thus for every actual square owner,
$$
 p^2\mid a^n+c\ \Longrightarrow\
 \log p\le (12\log2\log a+o(1))\frac{n}{\log\log n}.
$$
More generally multiply log p on the left by e−1 for a prime-power owner p^e of depth e≥2; the same radical-deficit bound holds. These are uniform over the actual owner choices at each sufficiently large row, since every repeated layer contributes to the nonnegative deficit. This is a quantitative cap, not an owner exclusion.

## 2. Accelerated height conversion on a fixed native-coordinate anchor

Adopt exactly the assumptions and notation of the earlier [strict-singleton theorem](shifted-power-native-coordinate-summability-strict-singletons.md), §§1–2. In particular n_0≥1 is a squarefree seed for a^n+c, the fixed positive progression step H freezes the specified small primes, and the native coordinate cylinders satisfy the local measure hypotheses (1) of that theorem. These hypotheses are about the actual contact bank relative to the fixed seed and anchor; we do not prove them for arbitrary a,c.

For any fixed C>12(log 2)(log a)H, the ABC cap proves that every actual square-owner prime on the prefix n=n_0+Ht, 1≤t≤N, lies below
$$
 X_N=\exp(CN/\log\log N)
$$
for large N. This follows by monotonicity of n/loglog n for large n and a fixed bound for the finitely many initial rows. Define from now on log_j X to mean the j-fold natural logarithm, and for convenience write
$$
 K(X)=(\log X)\log_3 X .
$$
Then K(X_N)=(C+o(1))N, since log_3 X_N=loglog N+o(1).

Consequently in the earlier native-cylinder rounding transfer proof, §3(7)–(8), the assumption Z(X)=o(log X) on the compatible native bank is replaceable by the weaker condition
$$
 Z(X)=o(K(X)).
$$
Indeed the finite native unions needed for actual rows in the prefix only involve p≤X_N; their total rounding loss is O(Z(X_N)+fixed prefix size)=o(N). All Haar-measure comparisons and the ordinary cutoff p≤κ N log N of that proof are unchanged. The argument uses the same actual cylinder assignments, not new hypothetical phases. More generally the earlier cylinder-complexity variant gives the same conclusion assuming only M_cyl(X)=o(K(X)), where M_cyl counts the minimal disjoint representing cylinders rather than prime providers. Hence under the coordinate measure condition and this relaxed count/complexity condition at least δN actual parameters in every large prefix are free of **every native square owner** and every ordinary owner below κN log N, exactly as in the original theorem.

If the fixed family on this progression were eventually nonsquarefree, selecting an actual owner per such survivor would give ≫N distinct ordinary strict-singleton square owners in the full positive-exponent prefix n≤n_0+HN, with prime p>κN log N and p≤X_N. The strict-singleton assertion uses their true square period p ord_p(a)>n_0+HN, not merely distinction within the chosen progression.

To state the height consequence without hiding the crucial early-contact property, fix a number C'>C and for any large X put
$$
 N(X)=\left\lfloor\frac{K(X)}{C'}\right\rfloor,\qquad
 J(X)=n_0+H N(X).
$$
Then loglog N(X)=log_3 X+o(1), so log X_{N(X)}≤(C/C'+o(1))log X<log X. Thus the selected distinct primes ≤X_N are actually ≤X. Define E_ord(X,J) to count genuine ordinary square-contact primes p≤X having a hit on the specified progression within the full positive-exponent prefix through J and having true square period greater than J. Under the hypotheses just stated and eventual nonsquarefreeness, we obtain
$$
 E_{\rm ord}(X,J(X))\gg K(X)
$$
for all sufficiently large X, with the lower cutoff p≫K(X)log_2 X as well. This accelerates the previous demand of order log X at exponent prefixes of size log X by a factor log_3 X in both the count and prefix size.

The **early-contact** qualification is essential for a meaningful upper-count criterion. For instance ordinary membership primes of a dyadic shift form a positive-density bank under the named verified ERH and the known ordinary-prime estimate, but many of their first square hits can be far later than the prefix J(X). Merely counting all primes ever having a contact is a much larger inventory. An upper bound E_ord(X,J(X))=o(K(X)) along an unbounded height sequence, under the local and native assumptions of this section, would contradict eventual badness on the fixed progression and yield infinitely many entirely squarefree values there. No such early-contact upper bound is obtained here.

## 3. Mixed strict-singleton demand with no native-bank count premise

The stronger original theorem, §5 and §5.1 of the earlier note, assumes only the native coordinate measure condition (1) and no native count/complexity hypothesis. Every sufficiently long actual prefix there has δN survivors on which every possible ordinary or native owner is a strict singleton in the full original exponent prefix. Ordinary owners exceed κN log N; native owners have true square period at least NB(N), with B(N)→infinity (depending on the local summable coordinate tail and a fixed α<1/2). This remains true independently of the present ABC cap. On each eventually bad survivor choose one owner; strict singleton periods make these distinct, and ABC now bounds all of them by X_N, whether native or ordinary.

With J(X) as above, let E_all(X,J) count primes of either type with a square hit on the progression in the indicated full prefix and true square period >J. Under only the local measure condition (1) and eventual nonsquarefreeness, the accelerated conclusion is therefore
$$
 E_{\rm all}(X,J(X))\gg K(X).
$$
In addition the choices can all have their true square periods divided by J(X) tending to infinity, uniformly over these selected witnesses; for the native type this follows from §5.1 with B(N), and for the ordinary type from p>κN log N. If one type's early strict count is o(K(X)) along a height sequence, the other type must supply a positive proportion of these witnesses, regardless of the size of either complete bank. If their sum is o(K(X)) along an unbounded sequence then the eventual fixed-progression failure is impossible.

These are actual mixed singleton pressures, not periodic-measure substitutes. In particular the local measure condition plus early mixed count O(log X) would already imply fixed-shift squarefree infinitude, by the diverging factor log_3 X. Neither condition has been established for the unrestricted actual dyadic or factorial owner bank.

For comparison one may also deduce a weighted necessary divergence for the union of all actual square-contact primes (or for the fixed set of those that are early strict witnesses at some growing prefix). The lower count A(X)≫K(X) for all large X and partial summation imply
$$
 \sum_{\substack{p\le X\\p\text{ in that bank}}}\frac1{\log p}
       \gg (\log_2 X)\log_3 X,
 \qquad
 \sum_{\substack{p\le X\\p\text{ in that bank}}}\frac1{\log p\,\log_3 p}
       \gg \log_2 X
$$
where small primes are omitted in the second expression. Indeed writing t=log p, the count lower bound is A(e^t)≫t loglog t, and the derivatives of 1/t and 1/(t loglog t) integrate the respective lower weights ∫ loglog t/t dt and ∫dt/t. For ordinary primes as a full eventual contact bank such divergences may already follow from positive membership density; the useful content here is the quantitative early strict witness count.

The remaining direct obstacle is a global upper estimate on early square owners at these logarithmic heights, or an unconditional proof of the required native local measure condition. Named ABC limits owner height but still permits a different genuine prime p at every survivor row, and gives no count bound on that moving inventory. The moving-cover specialization theorem likewise only excludes noncentral algebraic constraints; the actual identity R−c/D=a^n/D for a removed square D lies on precisely its permitted central branch. Neither ingredient closes the fixed-shift recurrence question.


**Conditional positive-density conclusion.** The survivor count gives more than a contradiction to eventual nonsquarefreeness if the upper early-owner count is available at all large scales. Write δ_1>0 for the fixed survivor proportion from the prior §5 theorem and N for the actual parameter prefix. Every square owner on a survivor is a strict singleton with prime ≤X_N, so it can spoil at most one survivor. Consequently
$$
 \#\{1\le t\le N:a^{n_0+Ht}+c\text{ is squarefree}\}
 \ \ge\ \delta_1 N-E_{\rm all}(X_N,n_0+HN)-O(1).
$$
(The O(1) can account for finitely many negative or zero initial values.) Thus if the mixed early strict count on these prefixes is o(K(X_N))=o(N) for all large N, the relative lower natural density of entirely squarefree rows in that fixed progression is at least δ_1. An o(N) bound along an unbounded sequence yields infinitely many squarefree rows and positive relative upper density. More generally a bound strictly below δ_1 N supplies a corresponding positive fraction. The same statement with ordinary early count alone holds under §2's stronger native-cylinder complexity condition, since those survivors have no native owner at all. This converts the count target into a conditional fixed-shift density, not just an inventory necessity; no such upper bound is presently proved.
