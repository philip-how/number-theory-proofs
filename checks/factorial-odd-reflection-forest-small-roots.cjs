// Exact finite reflected-edge check for odd parent rows m <= 17.
const factors = {"1":[2],"3":[7],"5":[11,11],"7":[71,71],"9":[19,71,269],"11":[39916801],"13":[83,75024347],"15":[59,479,46271341],"17":[661,537913,1000357]};
const expected = [[7,71,63,"2"],[9,71,61,"57"],[9,269,259,"189"],[11,39916801,39916789,"16817634"],[13,83,69,"63"],[13,75024347,75024333,"16159827"],[15,59,43,"40"],[15,479,463,"158"],[15,46271341,46271325,"36749593"],[17,661,643,"642"],[17,537913,537895,"226742"],[17,1000357,1000339,"359249"]];
let factorial = 1n, i = 0;
for (let m = 1; m <= 17; m++) {
  factorial *= BigInt(m);
  if (!(m & 1)) continue;
  const list = factors[m];
  if (list.reduce((t,p)=>t*BigInt(p),1n) !== factorial+1n) throw Error("factor product at m="+m);
  for (const p of new Set(list)) {
    for (let q = 2; q*q <= p; q++) if (p%q===0) throw Error("composite "+p);
    if (p <= 2*m+1) continue;
    const n=p-1-m,P=BigInt(p),M=P*P;
    let r=1n;
    for(let j=1n,N=BigInt(n);j<=N;j++) r=r*j%M;
    if ((r+1n)%P !== 0n || (r+1n)%M === 0n) throw Error("order test at p="+p+" n="+n);
    const line=[m,p,n,String((r+1n)/P)];
    if(JSON.stringify(line)!==JSON.stringify(expected[i++])) throw Error("unexpected residue");
  }
}
if(i!==expected.length) throw Error("incorrect number of candidate edges");
console.log("Checked all "+i+" candidate edges: no outgoing edge from any odd parent m <= 17.");
