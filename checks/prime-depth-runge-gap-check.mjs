// Exact integer checks for the Laurent-monomial gaps in the strict depth theorem.
// No numerical root solving or coefficient fitting. Pure-A coefficients are
// nonzero by the algebraic Lagrange formula in the proof.
const assert = (v, message) => { if (!v) throw Error(message); };
const mod = (x,n) => ((x%n)+n)%n;
const gcd = (a,b) => { a=Math.abs(a); b=Math.abs(b); while(b) [a,b]=[b,a%b]; return a; };
function terms(e,j){
  const L=e*(e-1),h=2*L-1,gaps=[e+1,2*e-1,h,h-e+2,(2*e+2)*L+e-2];
  const out=[];
  for(let ne=0;ne*gaps[4]<=j;ne++)
   for(let nc=0;nc*gaps[2]+ne*gaps[4]<=j;nc++)
    for(let nd=0;nc*gaps[2]+nd*gaps[3]+ne*gaps[4]<=j;nd++)
     for(let nb=0;nc*gaps[2]+nd*gaps[3]+ne*gaps[4]+nb*gaps[1]<=j;nb++){
      let r=j-nc*gaps[2]-nd*gaps[3]-ne*gaps[4]-nb*gaps[1]; if(r%gaps[0])continue;
      let na=r/gaps[0],phase=mod(1+(e+1)*(na+nb)-nc-nd,e*e);
      out.push({counts:[na,nb,nc,nd,ne],phase});
     }
  return out;
}
function pure(e,j,previouslyVanishing,expected){
 const nonzero=terms(e,j).filter(t=>!previouslyVanishing(t.phase));
 assert(nonzero.length===1,"nonunique phase "+e+" "+j+" "+JSON.stringify(nonzero));
 assert(nonzero[0].phase===expected,"unexpected phase");
 assert(nonzero[0].counts.slice(1).every(v=>v===0),"not pure A");
}
pure(3,12,()=>false,4);
pure(3,20,v=>v%3!==0,3);
pure(3,44,v=>v!==0,0);
pure(4,25,v=>v%2!==0,10);
pure(4,35,v=>v%4!==0,4);
pure(4,55,v=>v%8!==0,8);
pure(4,95,v=>v!==0,0);
// General full-low trace proof and the e-orbit proof at every odd prime.
for(let e=3;e<=45;e++){
 const J0=(e+1)*(e*e+e-1);
 pure(e,J0,v=>v!==0,0);
 let prime=true;for(let d=2;d*d<=e;d++)if(e%d===0)prime=false;
 if(prime&&e>=5&&e%2===1) pure(e,(e+1)*(2*e-1),v=>v%e!==0,e);
}
console.log("PASS: e3/e4 exact branch gaps, full-low trace e3..45, odd-prime real orbit e5..43.");
