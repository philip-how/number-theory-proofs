// Exact finite arithmetic checks for the mixed real norm identities.
// No test of abc, its asymptotic application, or an actual squarefree claim.
'use strict';
function sfparts(x){
 let d=1,u=1,n=x;
 for(let p=2;p*p<=n;p++){
  let j=0;while(n%p===0){n/=p;j++;}
  if(j){d*=p**(j%2);u*=p**Math.floor(j/2);}
 }
 if(n>1)d*=n;
 return [BigInt(d),BigInt(u)];
}
let rows=0,identities=0,units=0,exceptions=0,F0=1;
for(let n=2;n<=10;n++){
 F0*=n;
 for(let c of [1,2,3,4,5,6,7,8,9,10])if(F0%c===0){
  let F=BigInt(F0/c);if(F<=2n)continue;
  for(let s of [-1n,1n]){
   let [d,U]=sfparts(Number(F)),[Q,u]=sfparts(Number(F+s));
   if(d===1n||Q===1n||U%2n!==0n)continue;
   let D=d*Q,A=2n*F+s,B=2n*U*u;
   if(A*A-D*B*B!==1n)throw Error('unit');
   units++;
   for(let a=-8;a<=8;a++)for(let b=-8;b<=8;b++){
    let x=BigInt(a),y=BigInt(b),M=x*x-D*y*y,X=u*x-d*U*y,Y=u*x+d*U*y;
    if(X*Y!==u*u*M+s*d*y*y)throw Error('identity');
    if((A*x+D*B*y)**2n-D*(B*x+A*y)**2n!==M)throw Error('unit action');
    identities++;
   }
   for(let k of [-6n,-4n,-2n,2n,4n,6n]){
    let a=d*U*k,b=u*k,M=a*a-D*b*b;
    if(u*u*M+s*d*b*b!==0n||M!==-s*d*k*k)throw Error('exception');
    exceptions++;
   }
   rows++;
  }
 }
}
console.log(JSON.stringify({rows,units,identities,exceptions}));
