// Exact finite modular check for the higher-log fibre formula (17).
// Integers below are safely within Number's exact integer range.
'use strict';
function mod(x,m){x%=m;return x<0?x+m:x;}
function inv(a,m){let b=m,x=1,y=0;while(b){let q=Math.floor(a/b);[a,b]=[b,a-q*b];[x,y]=[y,x-q*y];}if(a!==1)throw Error('nonunit inverse');return mod(x,m);}
function pow(a,k,m){let b=1;while(k){if(k&1)b=b*a%m;a=a*a%m;k>>=1;}return b;}
let cases=0,targets=0,params=0;
for(let p of [5,7,11,13])for(let J=2;J<=4;J++){
 let P=p**J,M=P/p,quarter=inv(4,P);
 for(let D of [1,2,p+3,p*p+2])if(D%p){
  let chi=-1;for(let x=1;x<p;x++)if(x*x%p===D%p)chi=1;
  // log(<x>)/p = log(x^{p-1})/(p(p-1)),
  // truncate at k=J-1, since these test ranges have J<p.
  function lambda(x){
   x=mod(x,P);if(x%p===0)throw Error('not a unit');
   let z=mod(pow(x,p-1,P)-1,P),sum=0;
   for(let k=1;k<J;k++){
    let term=pow(z,k,P);if(term%p)throw Error('nonintegral term');
    sum=mod(sum+(k%2?1:-1)*(term/p)*inv(k,M),M);
   }
   return mod(sum*inv(p-1,M),M);
  }
  let obs=new Array(M).fill(0),exp=new Array(M).fill(p-2-chi),base=lambda(mod(-D*quarter,P));
  for(let r=0;r<P;r++)if(mod(r*r-D,p)!==0){
   obs[lambda(mod((r*r-D)*quarter,P))]++;
   params++;
  }
  for(let z=0;z<M;z++)exp[mod(base-p*inv(mod(D,M),M)*z*z,M)]++;
  if(obs.some((v,i)=>v!==exp[i]))throw Error(JSON.stringify({p,J,D,base}));
  cases++;targets+=M;
 }
}
console.log(JSON.stringify({cases,targets,params}));
