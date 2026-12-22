// Exact arithmetic for proofs/nonwieferich-density-small-prime-smith.md.
// No floating-point comparison is used.
const assert = require('node:assert/strict');
const gcd = (a,b) => b===0n ? (a<0n?-a:a) : gcd(b,a%b);
function R(a,b=1n) {
  a=BigInt(a); b=BigInt(b); if(b<0n){a=-a;b=-b}
  const g=gcd(a,b); return [a/g,b/g];
}
const add=(a,b)=>R(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);
const neg=a=>[-a[0],a[1]], sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>R(a[0]*b[1],a[1]*b[0]);
const cmp=(a,b)=>{const v=a[0]*b[1]-b[0]*a[1];return v<0n?-1:v>0n?1:0};
const min=(a,b)=>cmp(a,b)<0?a:b, max=(a,b)=>cmp(a,b)>0?a:b;
const zero=R(0),one=R(1),two=R(2),abs=a=>a[0]<0n?neg(a):a;
const W=t=>sub(max(zero,min(sub(mul(R(11),t),one),sub(one,t))),
              max(zero,min(sub(mul(R(7),t),one),sub(one,mul(R(5),t)))));
let ln2Upper=zero;
for(let j=0;j<10;j++)ln2Upper=add(ln2Upper,R(2n,BigInt(2*j+1)*3n**BigInt(2*j+1)));
ln2Upper=add(ln2Upper,R(2n*9n,21n*3n**21n*8n));
assert.deepEqual(ln2Upper,R(15628494739817537n,22547151857690460n));
const gLower=add(sub(R(25,66),R(13,48)),div(sub(R(3,2),mul(two,ln2Upper)),R(12)));
assert(cmp(gLower,R(11743,100000))>0);

const baseKnots=[zero,R(1,11),R(1,7),R(1,5),one];
function F(t){let s=zero;for(let i=1;i<baseKnots.length;i++){
  const a=baseKnots[i-1],b=min(t,baseKnots[i]);
  if(cmp(b,a)>0)s=add(s,div(mul(sub(b,a),add(W(a),W(b))),two));
}return s}
const delta0=R(181,1000),t0=div(sub(one,delta0),sub(R(5),delta0));
const t1=add(delta0,mul(sub(one,delta0),t0));
const cap=add(mul(delta0,F(t0)),sub(F(t1),F(t0)));
assert.deepEqual(cap,R(5422941,46382875));
assert(cmp(cap,R(11743,100000))<0);

const y=R(17,100), a=R(29,20), b=R(143,100), z=R(9,500);
let knots=[...baseKnots,z,...baseKnots.map(t=>mul(y,t))];
knots=knots.sort(cmp).filter((v,i)=>!i||cmp(v,knots[i-1]));
const K=(t,mid)=>sub(add(add(mul(a,W(t)),mul(b,W(div(t,y)))),cmp(mid,z)<0?one:zero),one);
let P=zero;
for(let i=1;i<knots.length;i++){
 const l=knots[i-1],r=knots[i],m=div(add(l,r),two),v=K(l,m),w=K(r,m);
 let s=zero;
 if(cmp(v,zero)>=0&&cmp(w,zero)>=0)s=mul(div(sub(r,l),two),add(v,w));
 else if(v[0]*w[0]<0n){const u=max(v,w);s=div(mul(div(sub(r,l),two),mul(u,u)),abs(sub(v,w)))}
 P=add(P,s);
}
assert.deepEqual(P,R(174973828121377n,12763209459000000n));
const rhs=add(mul(add(a,mul(b,y)),R(11743,100000)),mul(z,delta0));
const bound=sub(rhs,P);
assert.deepEqual(bound,R(2404199368366958447n,12763209459000000000n));
assert(cmp(bound,R(188,1000))>0);
console.log('Verified density lower bound:',bound.join('/'));
