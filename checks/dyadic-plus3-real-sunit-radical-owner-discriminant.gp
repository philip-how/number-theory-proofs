\\ Run with PARI/GP 2.17 (gp -fq checks/dyadic-plus3-real-sunit-radical-owner-discriminant.gp).
\\ Compares exact number-field discriminants, not just polynomial discriminants.
default(parisizemax,1073741824);
for(i=1,5, n=[5,5,17,57,57][i]; p=[5,7,5,5,5][i]; a=[1,1,1,1,2][i]; k=p^a; m=n-2; A=2^n+3; h=valuation(A,p); T=core(A); r=ceil(m/k); g=gcd(k,m); d=h%2; P=p^(a-min(a,(h-1)\2)); Ep=2*a*k-4*(k-P)/(p-1)+P*d; f=x^(2*k)-(2+3/2^m)*2^(r*k)*x^k+2^(2*r*k); D=nfdisc(f); predicted=(3*T)^k*2^(2*(k-g))*p^(Ep-k*d); if(D!=predicted,error("Discriminant mismatch")); print([n,p,a,h,valuation(D,p),Ep,valuation(D,2),2*(k-g)]));
print("PASS: all five exact field discriminants");
