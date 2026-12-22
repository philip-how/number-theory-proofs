\\ Verify six additional isolated squarefree rows of n!+209.
\\ Exact primality via PARI/GP isprime, not ispseudoprime.
default(parisizemax,1000000000);
a=[[96,[11,19,337,727,769207]],[116,[11,19,2357,63149]],[134,[11,19,509,39901]],[141,[11,19,3253,5623]],[177,[11,19,25577,6262429]],[178,[11,19,765383]]];
for(i=1,#a,n=a[i][1];s=a[i][2];r=(n!+209)/prod(j=1,#s,s[j]);if(type(r)!="t_INT",error("noninteger",n));p=concat(s,[r]);if(#Set(p)!=#p||prod(j=1,#p,p[j])!=n!+209||!prod(j=1,#p,isprime(p[j])),error("bad row",n));print("verified ",n))
