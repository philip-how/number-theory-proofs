/* Exact diagnostics of the C=1 primitive norm and fixed-limb ramified exponent,
   plus uniform root-ideal signed profile width. Not an empirical owner search. */
function chk(x,msg){if(!x)throw Error(msg)}
function pow(x,k){let a=1n;for(k=BigInt(k);k;k>>=1n,x*=x)if(k&1n)a*=x;return a}
function modpow(x,k,n){let a=1n;for(k=BigInt(k);k;k>>=1n,x=x*x%n)if(k&1n)a=a*x%n;return a}
function v(x,p){let h=0;while(x&&x%p===0n){x/=p;h++}return h}
function gaussMul(a,b){return [a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]]}
function gaussPow(a,n){let b=[1n,0n];for(;n;n>>=1,a=gaussMul(a,a))if(n&1)b=gaussMul(a,b);return b}
function gn(a){return a[0]*a[0]+a[1]*a[1]}
function phiC(C){return C===1?1:C/2}
let fullNorms=0,ramifiedChecks=0,limbNorms=0,phaseChecks=0,widthChecks=0;
for(let C of [1,2,4,8,16,32])for(let r of [3,5,7,11,13])for(let j=1;j<=3;j++){
 const n=r**j,m=n/r,P=BigInt(r);
 let X=pow(2n,m),A=C===1?pow(X,r)-1n:pow(X,C*r/2)+1n,B=C===1?X-1n:pow(X,C/2)+1n;
 chk(A%B===0n,"full norm quotient");let N=A/B;
 chk(N%2n===1n,"odd norm");fullNorms++;
 let e=v(N,P);
 chk(e<=phiC(C),"ramified exponent bound");
 if(C===1)chk(e===0,"Mersenne native only");
 if(C>1){let seed=pow(2n,C/2)+1n;chk(e===(seed%P===0n?1:0),"full norm exact ramification");}
 ramifiedChecks++;
 if(C===4){
  let prod=1n;
  for(const sign of [1n,-1n]){
   let rho=[sign,sign],u=gaussPow(rho,n),w=gaussPow(rho,m);
   let nn=gn([u[0]-1n,u[1]]),dd=gn([w[0]-1n,w[1]]);
   chk(nn%dd===0n,"Gaussian norm quotient");
   let L=nn/dd;prod*=L;chk(L%2n===1n&&v(L,P)<=e,"limb odd/ramified");
   // Show rho^m=c·2^((m−1)/2), fixed c∈{±1±i},
   let Z=pow(2n,(m-1)/2);
   chk(w[0]%Z===0n&&w[1]%Z===0n,"phase integral");
   let c=[w[0]/Z,w[1]/Z];chk((c[0]===1n||c[0]===-1n)&&(c[1]===1n||c[1]===-1n),"phase unit");
   // Exact fixed polynomial Φ_r(c Z) by geometric sum
   let y=[1n,0n],sum=[1n,0n],base=[c[0]*Z,c[1]*Z];
   for(let k=1;k<r;k++){y=gaussMul(y,base);sum=[sum[0]+y[0],sum[1]+y[1]]}
   chk(gn(sum)===L,"limb fixed polynomial");
   limbNorms++;phaseChecks++;
  }
  chk(prod===N,"both limb norms multiply");
 }
 for(let q=2;q<=25;q++){let K=Math.ceil(2*(r-1)/q)+(r-1)*Math.ceil(2/q);chk(K<=2*(r-1),"root ideal width");for(let s=1;s<=9;s++){let h=q*s;chk(2*h*(r-1)/q===2*s*(r-1),"root normalization");widthChecks++}}
}
console.log({fullNorms,ramifiedChecks,limbNorms,phaseChecks,widthChecks});
