// Exact rational polynomial basis reduction and composite-modulus evaluation checks.
// Run: node factorial-full-unit-lattice.cjs
// These finite checks complement, not replace, the proof.
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a};
const q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denom");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]};
const qadd=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),qneg=a=>[-a[0],a[1]],qsub=(a,b)=>qadd(a,qneg(b)),qmul=(a,b)=>q(a[0]*b[0],a[1]*b[1]),qdiv=(a,b)=>q(a[0]*b[1],a[1]*b[0]),zero=q(0);
const trim=a=>{while(a.length&&a[a.length-1][0]===0n)a.pop();return a},padd=(a,b)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>qadd(a[i]||zero,b[i]||zero))),pscale=(a,c,k)=>trim(Array.from({length:k+a.length},(_,i)=>i<k?zero:qmul(a[i-k],c))),pmul=(a,b,n=a.length+b.length-1)=>trim(Array.from({length:n},(_,i)=>{let s=zero;for(let j=0;j<=i;j++)s=qadd(s,qmul(a[j]||zero,b[i-j]||zero));return s}));
const deg=B=>Math.max(...B.map(p=>p.length-1));const lead=B=>B.map(p=>p[deg(B)]||zero);
function solveDependency(cols){const h=cols.length,r=cols[0].length,A=Array.from({length:r},(_,i)=>cols.map(c=>c[i]));let row=0,piv=[];for(let j=0;j<h;j++){let k=row;while(k<r&&A[k][j][0]===0n)k++;if(k===r)continue;[A[row],A[k]]=[A[k],A[row]];let inv=qdiv(q(1),A[row][j]);for(let k2=j;k2<h;k2++)A[row][k2]=qmul(A[row][k2],inv);for(let k2=0;k2<r;k2++)if(k2!==row&&A[k2][j][0]){let a=A[k2][j];for(let m=j;m<h;m++)A[k2][m]=qsub(A[k2][m],qmul(a,A[row][m]))}piv.push(j);row++}if(row===h)return null;let free=Array.from({length:h},(_,i)=>i).find(i=>!piv.includes(i));let v=Array.from({length:h},()=>zero);v[free]=q(1);piv.forEach((j,k)=>v[j]=qneg(A[k][free]));return v}
function basis(d,t){let h=d.length,m=t-1,fs=d.map(D=>Array.from({length:m},(_,j)=>q((-1n)**BigInt(j)*BigInt(D)**BigInt(j+1),BigInt(j+1))));let bs=[];for(let i=0;i<h;i++){let b=Array.from({length:h},()=>[]);if(i===0){b[0]=Array.from({length:t},(_,j)=>j===m?q(1):zero)}else{b[i]=[q(1)];let g=[];for(let k=0;k<m;k++){let c=fs[i][k];for(let j=1;j<=k;j++)c=qsub(c,qmul(fs[0][j],g[k-j]));g.push(qdiv(c,fs[0][0]))}b[0]=trim(g.map(qneg))}bs.push(b)}
 let iter=0;while(true){let dep=solveDependency(bs.map(lead));if(!dep)break;let j=dep.map((x,i)=>x[0]?i:-1).filter(i=>i>=0).sort((i,j)=>deg(bs[j])-deg(bs[i]))[0];let dj=deg(bs[j]),b=bs[j];for(let i=0;i<h;i++)if(i!==j&&dep[i][0])b=b.map((p,k)=>padd(p,pscale(bs[i][k],qdiv(dep[i],dep[j]),dj-deg(bs[i]))));if(deg(b)>=dj||deg(b)<0)throw Error("reduction failed");bs[j]=b;if(++iter>h*(t+1)+100)throw Error("loop")}
 bs.sort((a,b)=>deg(a)-deg(b));if(bs.reduce((s,b)=>s+deg(b),0)!==m)throw Error("degree sum failed");
 for(let b of bs){let sum=[];for(let i=0;i<h;i++)sum=padd(sum,pmul(b[i],fs[i],m));if(sum.some(x=>x[0]))throw Error("formal congruence failed")}
 return {bs,degrees:bs.map(deg),iter}
}
const lcm=(a,b)=>a/gcd(a,b)*b;
function factorial(n){let x=1n;for(let i=2n;i<=BigInt(n);i++)x*=i;return x}
function mod(a,m){let x=a%m;return x<0n?x+m:x}
function inv(a,m){let [x,y,v,w]=[mod(a,m),m,1n,0n];while(y){let z=x/y;[x,y]=[y,x-z*y];[v,w]=[w,v-z*w]}if(x!==1n)throw Error("not unit");return mod(v,m)}
function pw(a,e,m){a=mod(a,m);if(e<0n){a=inv(a,m);e=-e}let z=1n;while(e){if(e&1n)z=z*a%m;a=a*a%m;e>>=1n}return z}
function evalCheck(d,t,F,bs){let E=1n;for(let b of bs)for(let p of b)for(let c of p)E=lcm(E,c[1]);let K=E*factorial(2*t),M=F**BigInt(t);for(let b of bs){let vals=b.map(p=>p.reduce((s,c,j)=>s+(K/c[1])*c[0]*F**BigInt(j),0n));let prod=vals.reduce((s,a,i)=>s*pw(1n+BigInt(d[i])*F,a,M)%M,1n);if(prod!==1n)throw Error("actual evaluation failed");}return K}
function test(){let results=[],tested=0;for(let d of [[2,1],[6,3,2],[12,6,4,3],[6,-6,3,-3,2,-2],[1,-2,5],[4,7,9]]){let row=[];for(let t=1;t<=15;t++){let B=basis(d,t);for(let F of [4n,12n,120n,5040n]){evalCheck(d,t,F,B.bs);tested+=d.length}row.push(B.degrees)}results.push({d,row})}return {results,tested}}

console.log(JSON.stringify(test(),null,2));
