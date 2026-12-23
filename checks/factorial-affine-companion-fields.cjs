'use strict';
// Finite exact tests for affine quadratic companion identities, parity rows,
// independent column extraction, and the sign-vector norm image count.
// Run: node checks/factorial-affine-companion-fields.cjs
const assert=require('node:assert/strict');
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
const factorial=n=>{let f=1n;for(let j=2n;j<=BigInt(n);j++)f*=j;return f;};
const factor=n=>{assert(n>0n);const ans=new Map();for(let p=2n;p*p<=n;p+=p===2n?1n:2n){let v=0;while(n%p===0n){n/=p;v++;}if(v)ans.set(p,v);}if(n>1n)ans.set(n,1);return ans;};
const powmod=(a,e,p)=>{a=(a%p+p)%p;let z=1n;while(e){if(e&1n)z=z*a%p;a=a*a%p;e>>=1n;}return z;};
const addParity=(A,B)=>{let C=new Set(A);for(const q of B)if(C.has(q))C.delete(q);else C.add(q);return C;};
const parity=A=>new Set([...A].filter(([,e])=>e%2).map(([q])=>q));
const rank=rows=>{const piv=new Map();for(let x of rows){while(x){const k=x.toString(2).length-1;if(piv.has(k))x^=piv.get(k);else{piv.set(k,x);break;}}}return piv.size;};
const popcount=x=>{let n=0;while(x){n++;x&=x-1n;}return n;};
const cases=[[4,1,5,2],[5,1,11,2],[9,-1,11,2],[10,-32,13,2],[12,1,13,2],[15,2,43,3]];
let identities=0,rowsChecked=0;
for(const [n,c,p0,depth] of cases){
  const p=BigInt(p0),s=c>0?1n:-1n,F=factorial(n)/BigInt(Math.abs(c)),S=F+s;
  assert.equal(factorial(n)%BigInt(Math.abs(c)),0n);
  const Q=S/p**BigInt(depth),nu=BigInt(depth%2),u=p**BigInt(Math.floor(depth/2)),T=S/p**nu;
  assert.equal(T,u*u*Q);assert.equal(S%p**BigInt(depth),0n);assert.notEqual(Q%p,0n);
  let d0=1n;while(powmod(-s*d0*Q,(p-1n)/2n,p)!==1n)d0++;
  assert(d0<p);
  for(const H of [7,29,64]){
    const columns=[],largeRows=new Map(),Qpar=parity(factor(Q)),bigH=BigInt(H);
    let covered=0n;
    for(let j=1n;j<=bigH;j++){
      const d=d0+p*j,M=d*T-s,Qj=d*Q;
      assert.equal(M+s,u*u*Qj);
      assert.equal(d*F+s*(d-p**nu),p**nu*M);
      assert.equal(gcd(M,Qj),1n);
      assert.equal(gcd(d*F,d-p**nu),gcd(F,d-p**nu));
      assert.equal(powmod(M*Qj,(p-1n)/2n,p),1n);
      const mp=parity(factor(M)),dp=parity(factor(d));
      assert(mp.size||dp.size||Qpar.size);
      const full=addParity(addParity(mp,dp),Qpar);
      assert(full.size>0);
      columns.push(full);
      for(const q of mp)if(q>bigH){
        assert(!largeRows.has(q),'a prime greater than H may occur in only one M_j');
        assert(!dp.has(q)&&!Qpar.has(q));
        largeRows.set(q,Number(j)-1);covered|=1n<<(j-1n);
      }
      identities++;
    }
    const vectors=[];
    for(const [q,j] of largeRows){
      let x=0n;
      for(let i=0;i<H;i++)if(columns[i].has(q))x|=1n<<BigInt(i);
      assert((x>>BigInt(j))&1n);
      assert(popcount(x)<=2);
      vectors.push(x&covered);rowsChecked++;
    }
    assert(2*rank(vectors)>=popcount(covered));
    console.log('n=%d c=%d p=%d e=%d H=%d covered=%d F2-rank=%d',
      n,c,p0,depth,H,popcount(covered),rank(vectors));
  }
}
// Exhaustively check the sign-vector image formula for small cyclic-modulus menus.
let images=0;
for(let h=1;h<=4;h++){
  const recur=(rs=[])=>{
    if(rs.length<h){for(let r=1;r<=5;r++)recur([...rs,r]);return;}
    const encode=x=>x.join(',');
    const zero=rs.map(()=>0),gens=[];
    for(let m=0;m<(1<<h);m++)gens.push(rs.map((r,i)=>(m>>i&1)?1%r:(r-1)%r));
    const seen=new Set([encode(zero)]),queue=[zero];
    for(let p=0;p<queue.length;p++)for(const gen of gens){
      const x=queue[p].map((a,i)=>(a+gen[i])%rs[i]),key=encode(x);
      if(!seen.has(key)){seen.add(key);queue.push(x);}
    }
    const b=rs.filter(r=>r%2===0).length;
    const expected=rs.reduce((a,r)=>a*r,1)/2**Math.max(b-1,0);
    assert.equal(seen.size,expected);images++;
  };
  recur();
}
console.log('passed %d companion identities, %d parity rows, %d cyclic norm-image enumerations',identities,rowsChecked,images);
