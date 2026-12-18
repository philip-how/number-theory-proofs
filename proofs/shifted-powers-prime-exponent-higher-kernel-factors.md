# Many prescribed kernel factors on rational prime exponents: all powers except square kernels

*AI-assisted proof note. This concerns actual fixed-shift values \(N_n=2^n+3\) at prime exponents. It does not imply any whole value is squarefree. This argument differs from the previous quadratic Jacobi lock: odd residue characters can be neutralized at a fixed rational norm, and a quartic starter can be switched while every previous norm condition remains fixed. Neither mechanism treats the square kernel on prime exponents.*

**Theorem.** Fix an integer \(d\ge3\) and a count \(K_0\). There is a set of rational prime exponents of positive lower density among the rational primes on which \(2^n+3\) has \(K_0\) specified distinct prime factors at specified exact positive exponents not divisible by \(d\). Thus the number of prime factors of the \(d\)-free part is unbounded on prime exponents, with all finitely many prescriptions occurring on a positive-density family. For an odd prime \(k\mid d\) use the odd-character lane below. If \(d\) has no odd prime factor then \(4\mid d\), so use the quartic lane.

## Reciprocity and ray classes

Take \(K=\mathbb Q(\zeta_k)\) for an odd prime \(k\), or \(K=\mathbb Q(i)\) for \(k=4\). All fields are totally imaginary. We choose an algebraic integer \(\pi\) generating a degree-one prime ideal \(\mathfrak n\); its positive rational norm \(n=N_{K/\mathbb Q}\pi\) is a rational prime. For rational primes \(q\ne n\), let \(\chi_q(\pi)=(q/\mathfrak n)_k\) be the usual \(k\)-th power residue symbol, valued in \(\mu_k\), using the reduction of roots of unity at \(\mathfrak n\). In the uses below \(n\) is large and not a divisor of \(k\).

Let \(\kappa\) be the unique place above the rational prime dividing \(k\). Fix a local unit class of \(\pi\) at \(\kappa\) modulo a sufficiently high power of that rational prime, so all \(k\)-th Hilbert symbols involving \(\pi\) there depend only on the selected class. This follows by Hensel: a congruence subgroup \(1+\mathfrak m_\kappa^a\) with \(a>2v_\kappa(k)\) consists of \(k\)-th powers. At rational \(q\) different from the ramified prime and \(n\), Hilbert reciprocity gives
\[
 \chi_q(\pi)=c_q\,\prod_{\mathfrak q\mid q}(\pi/\mathfrak q)_k
 \tag{1}
\]
where \(c_q\in\mu_k\) is constant for the chosen wild local class. Indeed use the tame symbol convention \(b^{v(a)}/a^{v(b)}\) with the usual sign when both valuations are nonzero, for \((a,b)=(q,\pi)\). At \(\mathfrak n\) the factor is the inverse of \((q/\mathfrak n)_k\); at each \(\mathfrak q\mid q\) it is \((\pi/\mathfrak q)_k\), since \(q\) is unramified and has valuation one there. Other tame places are trivial, and all infinite places are complex. If \(q\) is the rational prime below \(\kappa\), only the local factor \(c_q\) remains in (1). Inverting the convention in every place gives the same reciprocity relation. See, for example, the global Hilbert product formula in Neukirch, Chapter VI, and the tame Hilbert symbol formula.

A finite simultaneous unit residue class for \(\pi\), modulo any rational integer \(M\), yields a positive lower proportion of rational primes \(n\). To see this, lift the class to \(\alpha\in\mathcal O_K\) by CRT, prime to \(M\). The ray class of \((\alpha)\) contains a positive asymptotic proportion of prime ideals. All but \(O_K(\sqrt X)\) ideals of norm at most \(X\) in the prime-ideal count have residue degree one. For a prime ideal \(\mathfrak n\) in that class, \(\mathfrak n(\alpha)^{-1}=(\beta)\) with \(\beta\equiv1\bmod M\); then \(\pi=\alpha\beta\) is integral, generates \(\mathfrak n\), and satisfies the exact required class. There are at most \([K:\mathbb Q]\) prime ideals of any prescribed rational prime norm. No class-number-one assumption is used.

For \(n>5\), ordinary Fermat gives \(N_n\equiv5\bmod n\). Multiplicativity consequently gives
\[
 \prod_{q\mid N_n}\chi_q(\pi)^{v_q(N_n)}=\chi_5(\pi).
 \tag{2}
\]
All factors are defined because \(n\nmid N_n\). Also, whenever \(\chi_q(\pi)\ne1\), one has \(n\nmid q-1\) (otherwise \(q\equiv1\bmod\mathfrak n\)). Hence for such a prime factor of \(N_n\), the modulus \(\operatorname{ord}_{q^{v_q(N_n)+1}}2\) is coprime to \(n\), since it divides a power of \(q\) times \(q-1\).

## Odd-character independence at fixed norms

Let \(k\) be an odd prime. At every unramified rational prime \(q\ne k\), the joint map from \((\mathcal O_K/q)^\times\) to rational norm in \(\mathbb F_q^\times\) and the product in (1) is onto. Write the residue algebra as a product of equal finite fields \(\mathbb F_{q^f}\), \(f=\operatorname{ord}_k(q)\). If \(q\not\equiv1\bmod k\), the norm and \(k\)-th character in even one component are onto with coprime group orders \(q-1,k\), hence jointly onto. If \(q\equiv1\bmod k\), identify the split components with \(\mathbb F_q\) and use one generator \(g\). At component \(i\) the reduction of \(\zeta_k\) is \(g^{(q-1)a_i/k}\), with \(a_i\) running through \((\mathbb Z/k)^\times\). For component exponents \(u_i\), the rational norm exponent is \(\sum u_i\bmod(q-1)\); the product-character exponent is \(\sum a_i^{-1}u_i\bmod k\). Two distinct coefficients \(a_i^{-1}\) suffice to realize every pair, regardless of the norm exponent. This is exactly where oddness enters: the quadratic case does not have two distinct coefficients.

Moreover the norm target can be prescribed modulo any \(q^j\) lifting the same residue modulo \(q\), without changing the \(k\)-th symbol. At each step, multiply a lift by \(1+q^j z\), whose norm is \(1+q^j\operatorname{Tr}(z)\bmod q^{j+1}\); the trace on the unramified finite residue algebra is onto (each finite-field component is separable). Thus arbitrary compatible norm digits can be prescribed. The fixed factor \(c_q\) from (1) never changes this freedom.

### Starter

Impose \(n\equiv3\bmod4\). This is possible by prescribing \(\pi\bmod4\) of norm 3, using \(\pi=1+2z\) and surjective trace mod 2 since \(k\) is odd. Thus \(5\nmid N_n\), and 2 and 3 never divide \(N_n\).

* If \(k\ne5\), fix \(\pi\equiv1\) modulo \(k^3\) at \(\kappa\), so all \(c_q=1\), including \(\chi_k=1\). At unramified 5, choose \(\pi\bmod5\) with \(\chi_5\ne1\).
* If \(k=5\), \(K_\kappa(5^{1/5})/K_\kappa\) is totally ramified of degree 5: the root has valuation \(4/5\) when \(v_\kappa(5)=4\). By local reciprocity its norm group excludes some local unit \(u\) (units map onto inertia, here the full Galois group). Fix \(\pi\equiv u\bmod 5^3\) at \(\kappa\). Then \(c_5=(5,u)_\kappa\ne1\) and (1) gives \(\chi_5\ne1\), with no tame contribution over 5. The other \(c_q\)'s are fixed constants; the norm-character independence remains unchanged.

Set \(B=\max(5,k)\). At every rational \(q\le B\) not among \(2,3,5,k\), use independence to prescribe \(\chi_q=1\). The starter 5 is a nondivisor of \(N_n\) and the ramified prime \(k\), if different from 5, has \(\chi_k=1\). Thus every \(q\le B\) contributes 1 to (2). The finite CRT modulus so far involves only primes \(\le B\).

### Induction, including shared modulus factors

Maintain a ray class with all prescribed valuations exact, all \(q\le B\) contributing 1, the fixed wild residue and 5 starter, and no prime divisor of its modulus exceeding \(B\). Choose \(\pi_0\) in the class with prime norm \(n_0>B\). By (2) there is \(q>B\) with \(\chi_q(\pi_0)^e\ne1\), \(e=v_q(N_{n_0})\); then \(e\) is not divisible by \(k\). Put \(D=\operatorname{ord}_{q^{e+1}}2\). It freezes this exact depth if \(n\equiv n_0\bmod D\). It is coprime to \(n_0\) as checked after (2), and its prime divisors are at most \(q\). Write \(M\) for the old modulus.

* At rational \(p\le B\) keep \(\pi\equiv\pi_0\) to the larger of the old modulus precision and \(v_p(D)\); this preserves the old class and any required norm congruence there, also at the ramified prime.
* At each new rational prime \(B<p\le q\), enforce \(\chi_p=1\) and, if \(p\mid D\), enforce norm \(n_0\bmod p^{v_p(D)}\), using the joint independence and norm lifting above. This is legitimate because \(n_0\) is a unit at every \(p\mid D\). If \(p=n_0\) it is not a divisor of \(D\), so freely choose a unit realizing the trivial character. No prior congruence exists at the new primes. In particular at the newly selected \(q\), neutralizing \(\chi_q\) does not alter the frozen exact valuation at all, even if it came from a high common-Wieferich lift.

All local residues assemble by CRT, the modulus involves only primes \(\le q\), and every rational prime norm in the new class has the new specified valuation and the old ones. Set \(B=q\) and iterate. This avoids the entire locking branch for odd \(k\). Compared with the old quadratic Jacobi note, it does not merely record large Wieferich depths: it actively freezes the original high depth while independently neutralizing that prime's odd-order character.

## Quartic lane: a switchable starter rather than independent characters

Take \(k=4\) and \(K=\mathbb Q(i)\). Fix \(\pi\equiv1\bmod2^A\) for any \(A\ge5\), which makes \(\pi\) a fourth power locally above 2 and hence all \(c_q=1\); its norm is 1 mod 4. At 5 choose norm \(n\equiv17\bmod25\); thus \(n\equiv17\bmod100\). On this progression
\[
 v_5(N_n)=2
\]
because \(2^{17}+3=25\cdot5243\), \(5\nmid5243\), and \(2^{100}\equiv1\bmod125\). Consequently the product on all primes except 5 is
\[
 \prod_{\substack{q\mid N_n\\q\ne5}}\chi_q(\pi)^{v_q(N_n)}
       =\chi_5(\pi)^{-1}.
 \tag{3}
\]

At every precision \(5^b\), the ring splits as \((\mathbb Z/5^b)\times(\mathbb Z/5^b)\); conjugation swaps the components and the rational norm is the product. At mod 5 the quartic characters in the two components have opposite coefficients (the reductions of \(i\) are inverse), so the factor in (1) is the character of their ratio. Changing components \((x,y)\mapsto(2x,2^{-1}y)\) preserves the norm modulo \(5^b\) and multiplies \(\chi_5\) by \(-1\), since the ratio multiplies by \(4=-1\bmod5\). This does not alter any other \(\chi_q\), whose local formula depends only on \(\pi\bmod q\) and the fixed place above 2. Thus the right-hand side of (3) has two choices while any already prescribed norm digits at 5 are held fixed.

Maintain **two** allowable residue classes modulo \(M\), identical away from 5 and related by this switch or its inverse at 5; in particular their norms agree modulo the whole \(M\). Require all \(q\le B,\ q\ne5\) to have the same quartic contribution to (3) across both classes, and previously selected exact valuations to be fixed. Initialize \(B=5\), \(M=2^A 5^2\); 2 and 3 never divide. Given the old fixed product over \(q\le B,\ q\ne5\), choose one of the two starter classes whose right side in (3) differs from it. Pick \(\pi_0\) in this class with prime norm \(n_0>B\), and choose the **least** \(q>B\) whose contribution is not 1. Such a \(q\) exists by (3), and its exact \(e=v_q(N_{n_0})\) is not divisible by 4.

Enlarge the away-from-5 modulus and prescribe residues of \(\pi_0\) there so as to keep all old constraints, all contributions of primes \(B<p\le q\), and the exact valuation at the selected \(q\). Explicitly:

* If \(p\ne n_0\) and \(\chi_p(\pi_0)=1\), keeping \(\pi\bmod p\) suffices except that the selected \(q\) is not of this type. If \(\chi_p(\pi_0)\ne1\), keep \(\pi\bmod p\) and require \(n\equiv n_0\bmod\operatorname{ord}_{p^{v_p(N_{n_0})+1}}2\). This freezes the exact valuation and contribution, and its period is coprime to \(n_0\) by the nontrivial-character argument after (2).
* If \(p=n_0<q\), do not prescribe \(\pi\equiv\pi_0\bmod p\) (it would be nonunit). Instead keep \(n\equiv n_0\bmod\operatorname{ord}_{p}2\), preserving nondivisibility of \(N_n\) by \(p\); that period divides \(p-1\) and so is coprime to \(n_0\).

The norm congruences away from 5 hold by prescribing \(\pi\equiv\pi_0\) modulo their local moduli. At 5, take the maximum of the necessary norm precision and the old one and first use \(\pi_0\bmod5^b\), then the 5-switch for the other member. These keep all required norm digits and flip only the right side of (3), not the contributions of processed primes. Every new modulus prime divisor is \(\le q\) and different from \(n_0\), so the two classes are units. This completes the induction with new \(B=q\). It uses no assumption about the valuation or Wieferich behavior of any selected prime beyond the witnessed \(4\nmid e\).

The switch changes the quartic character by its order-two element **while keeping its square unchanged**. It therefore cannot yield the quadratic parity theorem on rational prime rows. The [separate moving-auditor theorem](shifted-powers-moving-auditor-kernel-factors.md) covers parity on unrestricted integer arithmetic progressions, where reducedness is unnecessary.

## Simultaneous simple-factor / common-Wieferich square dichotomy

For every \(J\ge1\), a positive-density prime ray class of the odd-character lane simultaneously has either \(J\) specified valuation-one primes in every row, or \(J\) specified common-Wieferich square primes of bases 2 and 3 in every row. In the second alternative the positive exact square depths can also be frozen. Run \(2J-1\) selection rounds inside the same succession of norm-ray classes, keeping every new prime distinct as before. At a new active rational \(q\), write \(d_q=\operatorname{ord}_q2\), let \(\lambda_q\bmod d_q\) be its tame phase for \(-3\), put \(h=v_q(2^{d_q}-1)\), and \(w=v_q(2^{\lambda_q}+3)\).

* If \(h=1\), keep the tame congruence \(n\equiv n_0\bmod d_q\), and set the new target norm modulo \(q\) to any **nonzero** residue other than the unique square-lift residue. The latter is unique because the normalized first derivative in the tame phase is a unit; \(d_q\) is coprime to \(q\), so its lift parameter ranges through all norm residues modulo \(q\). There is room because \(q>B\ge5\). Prescribe \(\chi_q=1\) independently at this norm. The new exact valuation is 1. All new period factors other than \(q\) still divide \(d_q\) and hence are coprime to the old prime norm \(n_0\) by activity; the changed mod-\(q\) norm is a unit as required.
* If \(h\ge2\) and \(w=1\), the whole tame phase has exact valuation 1 since \(2^{d_q}\equiv1\bmod q^2\). Freeze the tame phase and neutralize the character.
* If \(h,w\ge2\), the original witness has exact valuation \(e\ge2\). Also \(2^{d_q}\equiv1\bmod q^2\) and \((-3)^{d_q}\equiv2^{\lambda_q d_q}\equiv1\bmod q^2\), so \(q\) is common Wieferich for bases 2 and 3. Freeze its witnessed exact \(e\) by the ordinary induction's norm congruence, neutralizing its character at the same norm. Thus this alternative concerns common-Wieferich primes on the **same actual prime rows**, not only infinitely many isolated common-Wieferich primes.

There are at least \(J\) selections of one type in \(2J-1\) rounds, and all rounds' exact valuations coexist on the final positive-density ray class. In particular if only finitely many common-Wieferich primes exist, the valuation-one counts are unbounded on positive-density prime-ray classes. Conversely, a uniform bound on valuation-one counts would force arbitrarily many distinct common-Wieferich square factors coexisting across suitable prime-ray classes. Neither alternative bounds unrelated square factors.
