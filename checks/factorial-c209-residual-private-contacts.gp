\\ PARI/GP 2.17.2; exact finite eight-residual singleton-contact test.
default(parisizemax,1000000000)
A=[[76,[11,19,83]],[78,[11,19,97,587,6871,38708023]],[79,[11,19,243009659]],[82,[11,19,22709,12664865694893]],[83,[11,19,112877,730203079670354449]],[84,[11,19]],[88,[11,19,37139,124819,8986547]],[90,[11,19,211,613,1559297,3028033]]]
H=5000000; B=4096
for(i=1,#A,n=A[i][1];fs=A[i][2];p=prod(j=1,#fs,fs[j]);R=(n!+209)/p;if(type(R)!="t_INT"||gcd(R,p)!=1||gcd(R,209)!=1||#Set(fs)!=#fs||!prod(j=1,#fs,isprime(fs[j]))||isprime(R),error("bad factor data",n));for(m=1,n-1,if(gcd(m!+209,R)!=1,error("backward",n,m)));a=Mod(1,R);q=Mod(1,R);for(h=1,H,a*=n+h;q*=a-1;if(h%B==0||h==H,if(gcd(lift(q),R)!=1,error("forward",n,h));q=Mod(1,R)));print("verified ",n," R ",R))
