for(n=1,107,N=2^n+3;f=factor(N);if(vecmax(f[,2])>3,error("fourth power",n,f));for(i=1,matsize(f)[1],if(!isprime(f[i,1]),error("bad prime",n,f)));if(factorback(f)!=N,error("product"));print(n,": ",f));
print("FIRST 107 FOURTH FREE");
quit
