\\ Certify four isolated squarefree shifted factorials using static ECPP proofs.
\\ Run from checks directory: gp -fq -s 128M < factorial-c209-four-isolated-ecpp.gp
default(parisizemax,1000000000);
rows=[[238,[11,19,31033]],[248,[11,19,3943,394579]],[360,[11,19,22381]],[403,[11,19]]];
for(i=1,#rows,n=rows[i][1];s=rows[i][2];r=(n!+209)/prod(j=1,#s,s[j]);if(type(r)!="t_INT",error("noninteger",n));p=concat(s,[r]);if(#Set(p)!=#p||prod(j=1,#p,p[j])!=n!+209||!prod(j=1,#s,isprime(s[j])),error("bad small factors or product",n));c=read(Str("c209-ecpp/",n,".txt"));if(c[1][1]!=r||!primecertisvalid(c),error("invalid prime certificate",n));print("verified ",n))
