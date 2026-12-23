// Exact finite arithmetic checks for the reduced-form specialization.
// This does not test abc or establish an asymptotic statement.
// All intermediate integers here are below 2^53.
'use strict';
function gcd(a,b){while(b)[a,b]=[b,a%b];return Math.abs(a);}
function sf(n){for(let q=2;q*q<=n;q++)if(n%(q*q)===0)return false;return true;}
function chi(d,p){let a=((d%p)+p)%p;if(a===0)return 0;for(let x=1;x<p;x++)if(x*x%p===a)return 1;return -1;}
function factor(n){let a=[];for(let p=2;p<=n;p++)if(n%p===0){let h=0;while(n%p===0){n/=p;h++;}a.push([p,h]);}return a;}
let report=[],systoleTests=0,privateDifferenceTests=0;
for(let u of [1,3,5,7,9,15,21]){
 for(let trial=0;trial<4;trial++){
  let Q=64*u*u+1+trial*40;while(!sf(Q)||Q%2===0)Q++;
  const D=Q%4===3?-Q:-4*Q,DD=u*u*D;
  let pred=new Set();
  for(let k=1;k<=u;k++)if(u%k===0){
   let t=u/k;
   for(let r=-k+1;r<=k;r++){
    let cn=(r*r-t*t*D)/4;
    if(Number.isInteger(cn)&&gcd(k,cn)===1)pred.add([k*k,k*r,cn].join(','));
   }
  }
  // Independent enumeration of all primitive reduced forms. Since Q>64u^2,
  // extension norm is too small for a nonrational principal generator.
  // A kernel form has a square leading coefficient a=k^2 and its two
  // ideal generators contained in kO (extension norm equality then forces kO).
  let actual=new Set(),forms=0;
  for(let a=1;a<=Math.floor(Math.sqrt(-DD/3));a++){
   for(let b=-a+1;b<=a;b++){
    let c=(b*b-DD)/(4*a);
    if(!Number.isInteger(c)||c<a||(c===a&&b<0)||gcd(gcd(a,b),c)!==1)continue;
    forms++;
    let k=Math.sqrt(a);
    if(Number.isInteger(k)&&u%k===0&&((-b-u*D)/2)%k===0)actual.add([a,b,c].join(','));
   }
  }
  if(actual.size!==pred.size||[...actual].some(x=>!pred.has(x)))throw Error(JSON.stringify({u,Q,actual:[...actual],pred:[...pred]}));
  let formula=factor(u).reduce((acc,[p,h])=>acc*p**(h-1)*(p-chi(D,p)),1);
  if(formula!==actual.size)throw Error(JSON.stringify({u,Q,formula,actual:actual.size}));
  if(factor(u).length===1&&factor(u)[0][1]===1&&Q%u!==0){
    let absr=[];
    for(const item of actual){
      let [a,b,c]=item.split(',').map(Number);
      if(a===1)continue;
      let minimum=Infinity;
      for(let x=-4;x<=4;x++)for(let y=-4;y<=4;y++){
        let z=a*x*x+b*x*y+c*y*y;
        if(z>0&&z%u!==0)minimum=Math.min(minimum,z);
      }
      if(minimum!==c)throw Error(JSON.stringify({u,Q,item,minimum}));
      systoleTests++;
      let r=Math.abs(b/u);if(!absr.includes(r))absr.push(r);
    }
    for(let x=0;x<absr.length;x++)for(let y=x+1;y<absr.length;y++){
      let d=Math.abs((absr[x]**2-absr[y]**2)/4);
      let lhs=Math.abs((absr[x]-absr[y])/2),rhs=(absr[x]+absr[y])/2;
      if(d!==lhs*rhs||lhs>u||rhs>u)throw Error(JSON.stringify({u,Q,absr,x,y}));
      privateDifferenceTests++;
    }
  }
  report.push({u,Q,D,forms,kernel:actual.size});
 }
}
const summary={cases:report.length,forms:report.reduce((a,r)=>a+r.forms,0),kernel:report.reduce((a,r)=>a+r.kernel,0),systoleTests,privateDifferenceTests,report};
console.log(JSON.stringify(summary,null,2));
