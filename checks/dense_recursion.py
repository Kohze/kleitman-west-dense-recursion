"""Audit the recurrence on small ground sets and the exterior charging argument."""
from collections import Counter
import csv
from itertools import combinations
from math import comb
from pathlib import Path
from random import Random
import json
from fractions import Fraction as F

if not __debug__:
    raise SystemExit("Enable assertions")
data = Path(__file__).resolve().parents[1] / 'evidence'


def table():
    with (data/'maxima_through_13.csv').open() as f:
        return {(n,r,m):2*e for n,r,m,e in
                (map(int,row) for row in list(csv.reader(f))[1:])}


def recurrence():
    values = table()
    assert len(values)==8857
    def score(n,r,m):
        return 0 if r in (0,n) else values[n,min(r,n-r),m]
    def branch(n,r,m):
        if not m:
            return 0
        k=max(i for i in range(r,n+1) if comb(i,r)<=m)
        t=m-comb(k,r)
        return r*(k-r)*comb(k,r)+2*(k-r+1)*t+score(k,r-1,t)
    stats=[]
    for n in range(6,14):
        counts=Counter()
        for r in range(3,n//2+1):
            V=comb(n,r)
            for m in range((V+1)//2,V):
                truth=score(n,r,m)
                a=branch(n,r,m)
                b=branch(n,r,V-m)+r*(n-r)*(2*m-V)
                assert a<=truth and b<=truth
                if max(a,b)<truth:
                    print('miss',n,r,m,truth//2,a//2,b//2)
                counts['tested']+=1
                counts['first']+=int(truth==a)
                counts['either']+=int(truth==max(a,b))
                if any(comb(k,r)==m for k in range(r,n)):
                    counts['binomial']+=1
                    counts['misses']+=int(truth!=a)
        stats.append([n]+[counts[key] for key in ('tested','first','either','binomial','misses')])
    return stats


def continuous():
    # Test the strict perturbation of Zeng's scalar bound at rational masses.
    # Count the interior cross terms in the kernel min(x,y)-xy.
    count=0
    for b in (F(i,30) for i in range(16,30)):
        for t in range(1,11):
            for u in range(t+1):
                X=[F(0)]*(10-t)+[b]*u+[1-b]*(t-u)
                K=sum(min(x,y)-x*y for x in X for y in X)
                assert K<=t*t*b*(1-b)
                assert (K==t*t*b*(1-b)) == (u in (0,t))
                count+=1
    return count


def transfer():
    rng=Random(51903)
    tests=edges=moved=danger=0
    for n in range(7,14):
        for r in range(3,min(n,6)+1):
            w=n-3
            outside=set(range(w,n))
            words=[frozenset(x) for x in combinations(range(n),r) if outside.intersection(x)]
            for p in (0.12,0.42,0.73,1):
                Z={x for x in words if rng.random()<p}
                sizes=Counter(x-{i} for x in Z for i in x)
                one={x for x in Z if len(x&outside)==1}
                left=Counter(x-outside for x in one)
                for threshold in (F(1,3),F(1,2),F(2,3)):
                    tests+=1
                    seen=set()
                    active={x for x,c in sizes.items() if c>=threshold*n}
                    for x in one:
                        h=next(iter(x&outside))
                        for i in x-outside:
                            for b in outside-x:
                                y=x-{i}|{b}
                                if y not in Z:
                                    continue
                                edges+=1
                                if left[x-outside]>=threshold**2*n:
                                    continue
                                moved+=1
                                if y-{b} in active and y-{h} in active:
                                    mark=(y-{h},i,h)
                                    assert mark not in seen
                                    seen.add(mark)
                                    assert (y-{h})&outside=={b}
                    danger+=len(seen)
                    assert len(seen)<=len(active)*n*(threshold**2*n)
                    assert len(seen)<=r*len(Z)*threshold*n
    return dict(trials=tests,contacts=edges,transfers=moved,two_active=danger)


if __name__=='__main__':
    report=dict(recursion=recurrence(),kernel=continuous(),charges=transfer())
    output=json.dumps(report,indent=2)+'\n'
    path=data/'dense_recursion.json'
    if path.exists():
        assert json.loads(path.read_bytes())==report
    else:
        path.write_text(output,encoding='utf-8')
    print(output)
