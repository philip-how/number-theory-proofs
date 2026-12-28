
function tree(items, getValue) {
 if(items.length===1)return {v:getValue(items[0]), item:items[0]};
 let cut=items.length>>1,a=tree(items.slice(0,cut),getValue),b=tree(items.slice(cut),getValue);return {v:a.v*b.v,a,b}
}
function rems(T,moduli) {
 if(!moduli.length)return [];
 const r=tree(moduli,x=>x.mod),out=[];
 function rec(n,x){x%=n.v;if(n.item)out.push([n.item.p,x]);else{rec(n.a,x);rec(n.b,x)}};
 rec(r,T);return out
}
function census(A, ps,e,exact) {
 let hits=[],zero=A.filter(x=>x.v===0n).map(x=>x.n),nz=A.filter(x=>x.v!==0n);
 let flagStats={nodes:0, flags:0,falseSplits:0};
 function visit(v,plist){
   flagStats.nodes++;
   let flags=rems(v.v,plist.map(p=>({p,mod:BigInt(p)**BigInt(e)}))).filter(x=>x[1]===0n).map(x=>x[0]);
   flagStats.flags+=flags.length;
   if(!flags.length)return;
   if(v.item){
     if(exact) flags=rems(v.v,flags.map(p=>({p,mod:BigInt(p)**BigInt(e+1)}))).filter(x=>x[1]!==0n).map(x=>x[0]);
     for(let p of flags)hits.push([v.item.n,p]);return
   }
   for(let p of flags){let m=BigInt(p)**BigInt(e);if(v.a.v%m!==0n&&v.b.v%m!==0n)flagStats.falseSplits++}
   visit(v.a,flags);visit(v.b,flags)
 };
 if(nz.length)visit(tree(nz,x=>x.v),ps);
 return {hits:hits.sort((a,b)=>a[0]-b[0]||a[1]-b[1]),zero,flagStats}
}
function primes(P){let ps=[];for(let p=2;p<=P;p++)if(!ps.some(q=>q*q<=p&&p%q===0))ps.push(p);return ps}
function brute(A,ps,e,exact) {let hits=[];for(let a of A)if(a.v)for(let p of ps){let m=BigInt(p)**BigInt(e);if(a.v%m===0n&&(!exact||a.v%(m*BigInt(p))!==0n))hits.push([a.n,p])}return hits}
let ps=primes(2000),checks=0,falseSplits=0;
for(let f of [[1],[-1],[-2],[0,-1],[3,-5,2],[-100,7,0,-2]]) {
 let A=[],F=1n;for(let n=1;n<=80;n++){F*=BigInt(n);let v=F;for(let k=0;k<f.length;k++)v+=BigInt(f[k])*BigInt(n)**BigInt(k);A.push({n,v:v<0n?-v:v})}
 for(let e=1;e<=4;e++)for(let exact of [false,true]){let r=census(A,ps,e,exact),b=brute(A,ps,e,exact);if(JSON.stringify(r.hits)!==JSON.stringify(b))throw Error("Mismatch");checks++;falseSplits+=r.flagStats.falseSplits}
}
// explicit split flag and omitted zero
let ex=census([{n:1,v:15n},{n:2,v:35n},{n:3,v:0n}], [2,3,5,7],2,false);
if(ex.hits.length!==0||ex.zero[0]!==3||ex.flagStats.falseSplits!==1)throw Error("split/zero");
text({checks,falseSplits,explicit:ex});
